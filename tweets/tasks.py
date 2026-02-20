from celery import shared_task
from .models import Tweet
from datetime import datetime
import tweepy
import os

@shared_task
def post_scheduled_tweet(tweet_id):
    tweet = Tweet.objects.get(id=tweet_id)
    
    client = tweepy.Client(
        consumer_key=os.getenv('TWITTER_API_KEY'),
        consumer_secret=os.getenv('TWITTER_API_SECRET'),
        access_token=tweet.account.access_token,
        access_token_secret=tweet.account.access_token_secret
    )
    
    try:
        response = client.create_tweet(text=tweet.content)
        tweet.status = 'posted'
        tweet.tweet_id = response.data['id']
        tweet.posted_at = datetime.now()
        tweet.save()
        return f"Tweet {tweet_id} posted successfully"
    except Exception as e:
        tweet.status = 'failed'
        tweet.save()
        return f"Failed to post tweet {tweet_id}: {str(e)}"

@shared_task
def check_scheduled_tweets():
    now = datetime.now()
    tweets = Tweet.objects.filter(
        status='scheduled',
        scheduled_time__lte=now
    )
    for tweet in tweets:
        post_scheduled_tweet.delay(tweet.id)

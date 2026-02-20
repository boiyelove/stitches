from ninja import NinjaAPI, Schema
from django.shortcuts import get_object_or_404
from .models import Tweet, TwitterAccount, SchedulePreset
from datetime import datetime

api = NinjaAPI()

class TweetSchema(Schema):
    id: int
    content: str
    status: str
    scheduled_time: datetime | None = None
    posted_at: datetime | None = None

class TweetCreateSchema(Schema):
    account_id: int
    content: str
    scheduled_time: datetime = None

class TweetUpdateSchema(Schema):
    content: str = None
    scheduled_time: datetime = None
    status: str = None

class PresetSchema(Schema):
    id: int
    name: str
    relative_time: str

class PresetCreateSchema(Schema):
    name: str
    relative_time: str

class AnalyticsSchema(Schema):
    total_tweets: int
    total_impressions: int
    total_engagements: int
    total_likes: int
    total_retweets: int
    engagement_rate: float
    week_over_week_change: float
    insights: list[str]

@api.get("/analytics", response=AnalyticsSchema)
def get_analytics(request):
    from datetime import timedelta
    from django.utils import timezone
    
    now = timezone.now()
    week_ago = now - timedelta(days=7)
    two_weeks_ago = now - timedelta(days=14)
    
    # Current week stats
    current_tweets = Tweet.objects.filter(
        status='posted',
        created_at__gte=week_ago
    )
    
    # Previous week stats
    previous_tweets = Tweet.objects.filter(
        status='posted',
        created_at__gte=two_weeks_ago,
        created_at__lt=week_ago
    )
    
    current_impressions = sum(t.impressions for t in current_tweets)
    current_engagements = sum(t.engagements for t in current_tweets)
    previous_engagements = sum(t.engagements for t in previous_tweets)
    
    # Calculate engagement rate
    engagement_rate = (current_engagements / current_impressions * 100) if current_impressions > 0 else 0
    
    # Calculate week-over-week change
    week_over_week = ((current_engagements - previous_engagements) / previous_engagements * 100) if previous_engagements > 0 else 0
    
    # Generate insights
    insights = []
    if engagement_rate > 5:
        insights.append("Great engagement rate! Your content resonates with your audience.")
    elif engagement_rate < 2:
        insights.append("Try posting at different times to improve engagement.")
    
    if week_over_week > 10:
        insights.append(f"Engagement up {week_over_week:.1f}% from last week. Keep it up!")
    elif week_over_week < -10:
        insights.append("Engagement declined. Consider refreshing your content strategy.")
    
    if current_tweets.count() < 3:
        insights.append("Post more consistently to build audience engagement.")
    
    return {
        'total_tweets': current_tweets.count(),
        'total_impressions': current_impressions,
        'total_engagements': current_engagements,
        'total_likes': sum(t.likes for t in current_tweets),
        'total_retweets': sum(t.retweets for t in current_tweets),
        'engagement_rate': round(engagement_rate, 2),
        'week_over_week_change': round(week_over_week, 2),
        'insights': insights if insights else ["Keep posting to gather more insights."]
    }


@api.get("/tweets", response=list[TweetSchema])
def list_tweets(request, account_id: int = None):
    tweets = Tweet.objects.all()
    if account_id:
        tweets = tweets.filter(account_id=account_id)
    return tweets

@api.post("/tweets", response=TweetSchema)
def create_tweet(request, payload: TweetCreateSchema):
    account = get_object_or_404(TwitterAccount, id=payload.account_id)
    tweet = Tweet.objects.create(
        account=account,
        content=payload.content,
        scheduled_time=payload.scheduled_time,
        status='scheduled' if payload.scheduled_time else 'draft'
    )
    return tweet

@api.get("/tweets/{tweet_id}", response=TweetSchema)
def get_tweet(request, tweet_id: int):
    return get_object_or_404(Tweet, id=tweet_id)

@api.put("/tweets/{tweet_id}", response=TweetSchema)
def update_tweet(request, tweet_id: int, payload: TweetUpdateSchema):
    tweet = get_object_or_404(Tweet, id=tweet_id)
    for attr, value in payload.dict(exclude_unset=True).items():
        setattr(tweet, attr, value)
    tweet.save()
    return tweet

@api.delete("/tweets/{tweet_id}")
def delete_tweet(request, tweet_id: int):
    tweet = get_object_or_404(Tweet, id=tweet_id)
    tweet.delete()
    return {"success": True}

# Preset endpoints
@api.get("/presets", response=list[PresetSchema])
def list_presets(request):
    # For demo, return default presets (in production, filter by user)
    presets = SchedulePreset.objects.all()[:10]
    return presets

@api.post("/presets", response=PresetSchema)
def create_preset(request, payload: PresetCreateSchema):
    # For demo, use user_id=1 (in production, use request.user)
    from django.contrib.auth.models import User
    user = User.objects.first()
    preset = SchedulePreset.objects.create(
        user=user,
        name=payload.name,
        relative_time=payload.relative_time
    )
    return preset

@api.delete("/presets/{preset_id}")
def delete_preset(request, preset_id: int):
    preset = get_object_or_404(SchedulePreset, id=preset_id)
    preset.delete()
    return {"success": True}

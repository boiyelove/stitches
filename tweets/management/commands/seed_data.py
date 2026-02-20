from django.core.management.base import BaseCommand
from django.utils import timezone
from django.contrib.auth.models import User
from datetime import timedelta
from tweets.models import TwitterAccount, Tweet, SchedulePreset

class Command(BaseCommand):
    help = 'Seed database with sample data'

    def handle(self, *args, **kwargs):
        # Clear existing data
        Tweet.objects.all().delete()
        TwitterAccount.objects.all().delete()
        SchedulePreset.objects.all().delete()
        
        # Create or get demo user
        user, _ = User.objects.get_or_create(username='demo', defaults={'email': 'demo@example.com'})

        # Create accounts
        account1 = TwitterAccount.objects.create(
            user=user,
            username='demouser',
            access_token='demo_token_1',
            access_token_secret='demo_secret_1'
        )

        account2 = TwitterAccount.objects.create(
            user=user,
            username='testaccount',
            access_token='demo_token_2',
            access_token_secret='demo_secret_2'
        )

        # Create default schedule presets
        SchedulePreset.objects.create(user=user, name='Today 2PM', relative_time='+2h')
        SchedulePreset.objects.create(user=user, name='Tomorrow 9AM', relative_time='+1d_9am')
        SchedulePreset.objects.create(user=user, name='Next Monday 10AM', relative_time='next_monday_10am')

        # Create scheduled tweets
        now = timezone.now()
        
        Tweet.objects.create(
            account=account1,
            content='Excited to announce our new product launch! 🚀 #ProductLaunch',
            scheduled_time=now + timedelta(hours=2),
            status='scheduled'
        )

        Tweet.objects.create(
            account=account1,
            content='Just finished an amazing book on productivity. Highly recommend! 📚',
            scheduled_time=now + timedelta(days=1),
            status='scheduled'
        )

        Tweet.objects.create(
            account=account1,
            content='Working on some exciting features. Stay tuned! 💻',
            scheduled_time=now + timedelta(days=2),
            status='scheduled'
        )

        Tweet.objects.create(
            account=account2,
            content='Great meeting with the team today. Lots of progress! 🎯',
            scheduled_time=now + timedelta(hours=5),
            status='scheduled'
        )

        # Create posted tweets
        Tweet.objects.create(
            account=account1,
            content='Good morning everyone! Hope you have a great day! ☀️',
            scheduled_time=now - timedelta(hours=2),
            status='posted'
        )

        Tweet.objects.create(
            account=account1,
            content='Just launched our new website! Check it out 🌐',
            scheduled_time=now - timedelta(days=1),
            status='posted'
        )

        Tweet.objects.create(
            account=account1,
            content='Thank you for 1000 followers! 🎉',
            scheduled_time=now - timedelta(days=3),
            status='posted'
        )

        # Create draft tweets
        Tweet.objects.create(
            account=account1,
            content='Draft: Thinking about writing a blog post on...',
            scheduled_time=now + timedelta(days=7),
            status='draft'
        )

        Tweet.objects.create(
            account=account1,
            content='Draft: Ideas for next quarter goals',
            scheduled_time=now + timedelta(days=8),
            status='draft'
        )

        self.stdout.write(self.style.SUCCESS('Successfully seeded database with sample data'))
        self.stdout.write(f'Created {TwitterAccount.objects.count()} accounts')
        self.stdout.write(f'Created {Tweet.objects.count()} tweets')
        self.stdout.write(f'Created {SchedulePreset.objects.count()} presets')

from django.db import models
from django.contrib.auth.models import User


class TwitterAccount(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='twitter_accounts')
    username = models.CharField(max_length=100)
    access_token = models.CharField(max_length=500)
    access_token_secret = models.CharField(max_length=500)
    created_at = models.DateTimeField(auto_now_add=True)

    def __str__(self):
        return f"@{self.username}"


class Tweet(models.Model):
    STATUS_CHOICES = [
        ('draft', 'Draft'),
        ('scheduled', 'Scheduled'),
        ('posted', 'Posted'),
        ('failed', 'Failed'),
    ]

    account = models.ForeignKey(TwitterAccount, on_delete=models.CASCADE, related_name='tweets')
    content = models.TextField(max_length=280)
    image_url = models.URLField(blank=True, null=True)
    scheduled_time = models.DateTimeField(blank=True, null=True)
    status = models.CharField(max_length=20, choices=STATUS_CHOICES, default='draft')
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    # Analytics fields
    impressions = models.IntegerField(default=0)
    engagements = models.IntegerField(default=0)
    likes = models.IntegerField(default=0)
    retweets = models.IntegerField(default=0)
    replies = models.IntegerField(default=0)

    class Meta:
        ordering = ['-created_at']

    def __str__(self):
        return f"{self.content[:50]}... ({self.status})"


class SchedulePreset(models.Model):
    user = models.ForeignKey(User, on_delete=models.CASCADE, related_name='presets')
    name = models.CharField(max_length=100)
    relative_time = models.CharField(max_length=50)  # e.g., "+2h", "+1d", "next_monday_10am"
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ['created_at']
        unique_together = ['user', 'name']

    def __str__(self):
        return f"{self.name} ({self.relative_time})"

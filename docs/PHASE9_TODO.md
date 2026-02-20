# Phase 9: Uzor Enhancements - Implementation TODO

## Overview
Implement P0 enhancements and P1 features identified in the User Journey Triage to optimize for Uzor persona.

**Target:** Week 5
**Priority:** P0 (Critical for Uzor)
**Estimated Time:** 5-7 days

---

## P0 Enhancements (Must Have)

### 1. Quick Schedule Presets (Day 1)

**Goal:** Enable scheduling in < 5 taps, < 30 seconds

#### Backend Tasks
- [ ] Create `SchedulePreset` model
  - Fields: id, name, relativeTime (e.g., "+2h", "+1d"), userId
  - Default presets: "Today 2PM", "Tomorrow 9AM", "Next Monday 10AM"
- [ ] Add `/api/presets` endpoints (GET, POST, DELETE)
- [ ] Seed default presets for all users

#### Frontend Tasks
- [ ] Create `SchedulePreset` Freezed model
- [ ] Create `PresetService` for API calls
- [ ] Create `presetProvider` with Riverpod
- [ ] Store presets in Hive for offline access
- [ ] Update `TweetComposerScreen`:
  - Add preset chips at top (horizontal scroll)
  - One-tap preset selection
  - Show calculated time on preset button
  - Custom preset creation dialog
- [ ] Add preset management in Settings
- [ ] Update `TweetComposerProvider`:
  - Add `scheduleWithPreset(presetId)` method
  - Calculate absolute time from relative time

#### Testing
- [ ] Verify < 5 taps to schedule with preset
- [ ] Verify < 30 seconds total time
- [ ] Test custom preset creation
- [ ] Test preset persistence across sessions
- [ ] Test offline preset usage

#### Acceptance Criteria
- [ ] 3 default presets visible in composer
- [ ] One-tap scheduling with preset
- [ ] User can create custom presets
- [ ] Presets work offline
- [ ] Time calculation respects timezone

---

### 2. Prominent Account Indicator (Day 1-2)

**Goal:** Always show active account, enable < 3 second switching

#### Backend Tasks
- [ ] Add account color generation endpoint
- [ ] Return account metadata (avatar, color) in all responses

#### Frontend Tasks
- [ ] Create `AccountBadge` widget
  - Show avatar, username, dropdown icon
  - Generate color from username hash
  - Tap to open account switcher
- [ ] Create `AccountSwitcher` bottom sheet
  - List all accounts with colors
  - Show active account indicator
  - Quick switch on tap
- [ ] Update `DashboardScreen`:
  - Add `AccountBadge` to AppBar leading
  - Add connectivity status to AppBar actions
  - Remove account switching from settings
- [ ] Update all screens to show `AccountBadge` in AppBar
- [ ] Add swipe gesture for account switching:
  - Swipe left/right on account badge
  - Animate transition
- [ ] Update `ActiveAccountProvider`:
  - Add color generation method
  - Persist last used account
  - Emit events on switch

#### Testing
- [ ] Verify account badge visible on all screens
- [ ] Verify < 3 second switch time
- [ ] Test swipe gesture switching
- [ ] Test color consistency
- [ ] Test wrong account prevention

#### Acceptance Criteria
- [ ] Account badge always visible in top bar
- [ ] Account switcher opens in < 1 second
- [ ] Switch completes in < 3 seconds total
- [ ] Color coding consistent across app
- [ ] Swipe gesture works smoothly

---

### 3. Enhanced Analytics with ROI Metrics (Day 2-3)

**Goal:** Show engagement rate, week-over-week comparison, enable export

#### Backend Tasks
- [ ] Update `/api/analytics` endpoint:
  - Add engagement rate calculation
  - Add week-over-week comparison
  - Add best performing content insights
  - Add optimal posting time analysis
- [ ] Create analytics export endpoint:
  - Generate summary image
  - Return as base64 or URL

#### Frontend Tasks
- [ ] Update `TweetAnalytics` model:
  - Add `engagementRate` field
  - Add `weekOverWeekChange` field
  - Add `insights` list
- [ ] Update `AnalyticsScreen`:
  - Add engagement rate card (prominent)
  - Add week-over-week comparison with % change
  - Add insights panel with recommendations
  - Add export button in AppBar
  - Show best performing tweets
  - Show optimal posting times
- [ ] Create `AnalyticsExporter` service:
  - Use `screenshot` package
  - Capture analytics view as image
  - Share via system share sheet
- [ ] Add engagement rate formula:
  - `(likes + retweets + replies) / impressions * 100`
- [ ] Add growth rate formula:
  - `(currentWeek - lastWeek) / lastWeek * 100`

#### Testing
- [ ] Verify engagement rate calculation
- [ ] Verify week-over-week accuracy
- [ ] Test export functionality
- [ ] Test share to manager
- [ ] Test insights relevance

#### Acceptance Criteria
- [ ] Engagement rate displayed prominently
- [ ] Week-over-week % change shown with color (green/red)
- [ ] Export generates shareable image
- [ ] Insights show 3+ actionable recommendations
- [ ] Export completes in < 5 seconds

---

### 4. Queue Visibility & Manual Sync (Day 3)

**Goal:** Show offline queue status, enable manual sync

#### Backend Tasks
- [ ] No backend changes needed (already supports queue)

#### Frontend Tasks
- [ ] Create `QueueStatusBadge` widget:
  - Show offline icon when disconnected
  - Show queue count badge
  - Tap to open queue details
- [ ] Create `QueueDetailsScreen`:
  - List queued tweets
  - Show retry count and errors
  - Manual sync button
  - Sync progress indicator
  - Delete from queue option
- [ ] Update `DashboardScreen` AppBar:
  - Add `QueueStatusBadge` to actions
  - Update in real-time
- [ ] Update `QueueProcessor`:
  - Add manual sync trigger
  - Add progress tracking
  - Emit sync events
- [ ] Add sync progress notifications:
  - "Syncing X of Y tweets..."
  - "Sync complete: X succeeded, Y failed"

#### Testing
- [ ] Test offline indicator visibility
- [ ] Test queue count accuracy
- [ ] Test manual sync trigger
- [ ] Test sync progress updates
- [ ] Test error handling

#### Acceptance Criteria
- [ ] Queue badge visible in top bar
- [ ] Badge shows accurate count
- [ ] Manual sync completes in < 30 seconds
- [ ] Progress shown during sync
- [ ] Failed tweets stay in queue with error

---

### 5. Draft Auto-Save Optimization (Day 4)

**Goal:** Reduce auto-save to 10 seconds, add crash recovery

#### Backend Tasks
- [ ] No backend changes needed

#### Frontend Tasks
- [ ] Update `HiveDraftProvider`:
  - Reduce auto-save interval to 10 seconds
  - Add crash detection on app start
  - Add recovery notification
- [ ] Create `DraftRecoveryService`:
  - Check for unsaved drafts on startup
  - Show notification with count
  - Tap notification to open composer
- [ ] Update `TweetComposerProvider`:
  - Debounce auto-save to 10 seconds
  - Mark draft as "in-progress"
  - Clear "in-progress" on successful post
- [ ] Add draft backup before risky operations:
  - Before posting
  - Before deleting
  - Before app termination

#### Testing
- [ ] Test 10 second auto-save
- [ ] Test crash recovery (force quit app)
- [ ] Test recovery notification
- [ ] Test draft restoration
- [ ] Verify 0% draft loss

#### Acceptance Criteria
- [ ] Drafts auto-save every 10 seconds
- [ ] Crash recovery shows notification
- [ ] Notification shows draft count
- [ ] Tap notification opens composer
- [ ] Zero draft losses

---

## P1 Features (High Value)

### 6. Optimal Posting Time Suggestions (Day 5)

**Goal:** AI-powered best time recommendations

#### Backend Tasks
- [ ] Create analytics aggregation job:
  - Analyze engagement by hour/day
  - Calculate weighted averages
  - Store recommendations per account
- [ ] Create `/api/analytics/optimal-times` endpoint:
  - Return top 3 optimal times
  - Include confidence level
  - Fallback to industry benchmarks
- [ ] Add Celery task for weekly recalculation

#### Frontend Tasks
- [ ] Create `OptimalTime` model
- [ ] Create `OptimalTimeService`
- [ ] Create `optimalTimeProvider`
- [ ] Update `TweetComposerScreen`:
  - Show "Best time" badge
  - One-tap to schedule at optimal time
  - Info icon with explanation
  - Show confidence level
- [ ] Cache recommendations for 7 days

#### Testing
- [ ] Test recommendation accuracy
- [ ] Test one-tap scheduling
- [ ] Test fallback for new accounts
- [ ] Test timezone handling

#### Acceptance Criteria
- [ ] Shows top 3 optimal times
- [ ] One-tap scheduling works
- [ ] Confidence level displayed
- [ ] Updates weekly
- [ ] Fallback for < 30 tweets

---

### 7. Content Calendar View (Day 6)

**Goal:** Visual calendar with drag-and-drop

#### Backend Tasks
- [ ] Update `/api/tweets` to support batch updates
- [ ] Add conflict detection for same-time posts

#### Frontend Tasks
- [ ] Add `table_calendar` package
- [ ] Create `CalendarScreen`:
  - Month/week/day views
  - Color-coded by account
  - Show tweet count per day
  - Highlight gaps in schedule
- [ ] Add drag-and-drop rescheduling:
  - Long-press to drag
  - Drop on new date/time
  - Optimistic update
  - Sync to backend
- [ ] Add quick add from calendar:
  - Tap empty slot
  - Open composer with pre-filled time
- [ ] Add gap detection:
  - Highlight days without posts
  - Suggest filling gaps

#### Testing
- [ ] Test drag-and-drop
- [ ] Test color coding
- [ ] Test quick add
- [ ] Test gap detection

#### Acceptance Criteria
- [ ] Calendar loads in < 2 seconds
- [ ] Drag-and-drop updates schedule
- [ ] Color coding matches accounts
- [ ] Shows tweet count per day
- [ ] Highlights gaps

---

### 8. Bulk Scheduling (Day 7)

**Goal:** Schedule multiple tweets via CSV

#### Backend Tasks
- [ ] Create `/api/tweets/bulk` endpoint:
  - Accept CSV data
  - Validate all tweets
  - Transaction handling (all or nothing)
  - Return error report
- [ ] Add batch processing with progress

#### Frontend Tasks
- [ ] Add `file_picker` package
- [ ] Create `BulkScheduleScreen`:
  - CSV file picker
  - Preview table
  - Validation errors
  - Bulk edit options
  - Schedule button
- [ ] Create CSV parser:
  - Format: content, date, time, account
  - Validation rules
  - Error reporting
- [ ] Add progress indicator for large batches
- [ ] Add template download option

#### Testing
- [ ] Test CSV import
- [ ] Test validation
- [ ] Test bulk scheduling
- [ ] Test error handling

#### Acceptance Criteria
- [ ] User can import CSV
- [ ] Validation shows errors
- [ ] Preview shows all tweets
- [ ] Schedule up to 100 tweets
- [ ] Error rate < 5%

---

## Testing & Validation

### Unit Tests
- [ ] Preset time calculation
- [ ] Engagement rate formula
- [ ] Week-over-week calculation
- [ ] Queue sync logic
- [ ] Draft auto-save debouncing
- [ ] Optimal time algorithm
- [ ] CSV parser validation

### Widget Tests
- [ ] AccountBadge rendering
- [ ] QueueStatusBadge updates
- [ ] Preset chip selection
- [ ] Analytics export
- [ ] Calendar drag-and-drop

### Integration Tests
- [ ] End-to-end Uzor journey
- [ ] Quick schedule flow (< 30s)
- [ ] Account switch flow (< 3s)
- [ ] Analytics export flow
- [ ] Offline queue flow
- [ ] Draft recovery flow

### Manual Testing
- [ ] All Uzor user flows
- [ ] Performance benchmarks
- [ ] Offline scenarios
- [ ] Multi-account scenarios
- [ ] Edge cases

---

## Success Criteria

### Performance Metrics
- [ ] Time to schedule: < 30 seconds
- [ ] Taps to schedule: < 5
- [ ] Account switch time: < 3 seconds
- [ ] Analytics load time: < 2 seconds
- [ ] Queue sync time: < 30 seconds
- [ ] Draft auto-save: 10 seconds

### Quality Metrics
- [ ] Flutter analyze: 0 errors, 0 warnings
- [ ] Draft loss rate: 0%
- [ ] Wrong account posts: 0%
- [ ] Offline success rate: 95%+
- [ ] Export success rate: 100%

### User Experience
- [ ] Quick preset adoption: 70%+
- [ ] Account awareness: 100%
- [ ] Analytics export usage: 50%+
- [ ] Queue visibility: 100%
- [ ] User satisfaction: 4.5/5

---

## Commit Strategy

After each feature completion:
1. Run `flutter analyze` (0 errors required)
2. Test feature thoroughly
3. Commit with descriptive message
4. Update this TODO with completion status

**Commit Format:**
```
feat(presets): add quick schedule presets
feat(accounts): add prominent account indicator
feat(analytics): add ROI metrics and export
feat(queue): add queue visibility and manual sync
feat(drafts): optimize auto-save to 10 seconds
feat(optimal): add optimal posting time suggestions
feat(calendar): add content calendar view
feat(bulk): add bulk scheduling via CSV
```

---

## Dependencies

### New Packages Required
```yaml
dependencies:
  screenshot: ^2.1.0        # Analytics export
  table_calendar: ^3.0.9    # Calendar view
  file_picker: ^6.1.1       # CSV import
  csv: ^5.1.1               # CSV parsing
```

### Existing Packages
- Hive (presets, queue)
- Riverpod (state management)
- Freezed (models)
- connectivity_plus (offline detection)
- flutter_local_notifications (recovery notifications)

---

## Phase 9 Completion Checklist

### P0 Features
- [ ] Quick schedule presets implemented
- [ ] Prominent account indicator implemented
- [ ] Enhanced analytics with ROI implemented
- [ ] Queue visibility implemented
- [ ] Draft auto-save optimized

### P1 Features
- [ ] Optimal posting time suggestions implemented
- [ ] Content calendar view implemented
- [ ] Bulk scheduling implemented

### Documentation
- [ ] Update README.md with new features
- [ ] Create PHASE9_COMPLETE.md
- [ ] Update TODO.md status
- [ ] Update CHECKPOINT.md

### Quality Assurance
- [ ] All tests passing
- [ ] Flutter analyze clean
- [ ] Performance benchmarks met
- [ ] Uzor journey validated
- [ ] All personas tested

### Deployment
- [ ] Code generation run
- [ ] Backend migrations applied
- [ ] Seed data updated
- [ ] Git commit with tag
- [ ] Release notes prepared

---

**Status:** Ready to Start
**Next Action:** Begin with Quick Schedule Presets (Day 1)

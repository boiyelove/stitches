import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/app_theme.dart';

import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'dart:io';
import '../providers/tweet_composer_provider.dart';
import '../providers/accounts_provider.dart';
import '../providers/connectivity_provider.dart';
import '../providers/preset_provider.dart';
import '../utils/snackbar_helper.dart';
import '../utils/validation_helper.dart';

class TweetComposerScreen extends ConsumerStatefulWidget {
  const TweetComposerScreen({super.key});

  @override
  ConsumerState<TweetComposerScreen> createState() => _TweetComposerScreenState();
}

class _TweetComposerScreenState extends ConsumerState<TweetComposerScreen> {
  final TextEditingController _textController = TextEditingController();
  final ImagePicker _imagePicker = ImagePicker();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  DateTime _calculateTimeFromPreset(String relativeTime) {
    final now = DateTime.now();
    if (relativeTime == '+2h') {
      return now.add(const Duration(hours: 2));
    } else if (relativeTime == '+1d_9am') {
      return DateTime(now.year, now.month, now.day + 1, 9, 0);
    } else if (relativeTime == 'next_monday_10am') {
      int daysUntilMonday = (DateTime.monday - now.weekday + 7) % 7;
      if (daysUntilMonday == 0) daysUntilMonday = 7;
      return DateTime(now.year, now.month, now.day + daysUntilMonday, 10, 0);
    }
    return now.add(const Duration(hours: 2));
  }

  Future<void> _pickImage() async {
    final XFile? image = await _imagePicker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      ref.read(tweetComposerProvider.notifier).addImage(image.path);
    }
  }

  Future<void> _pickScheduleTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (date != null && mounted) {
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );

      if (time != null) {
        final scheduledTime = DateTime(
          date.year,
          date.month,
          date.day,
          time.hour,
          time.minute,
        );
        ref.read(tweetComposerProvider.notifier).setScheduledTime(scheduledTime);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final composerState = ref.watch(tweetComposerProvider);
    final activeAccount = ref.watch(activeAccountProvider);
    final presetsAsync = ref.watch(presetListProvider);
    final characterCount = composerState.characterCount;
    final isValid = characterCount > 0 && characterCount <= 280;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 40, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: AppColors.textPrimary, size: 24),
                ),
                const Expanded(
                  child: Text(
                    'New post',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 48),
              ],
            ),
          ),
          
          // Quick Schedule Presets
          presetsAsync.when(
            data: (presets) => Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: presets.length,
                itemBuilder: (context, index) {
                  final preset = presets[index];
                  final calculatedTime = _calculateTimeFromPreset(preset.relativeTime);
                  final isSelected = composerState.scheduledTime != null &&
                      composerState.scheduledTime!.difference(calculatedTime).inMinutes.abs() < 5;
                  
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ActionChip(
                      label: Text(preset.name),
                      backgroundColor: isSelected ? AppColors.primary : AppColors.cardBackground,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : AppColors.textPrimary,
                        fontSize: 14,
                      ),
                      onPressed: () {
                        ref.read(tweetComposerProvider.notifier).setScheduledTime(calculatedTime);
                      },
                    ),
                  );
                },
              ),
            ),
            loading: () => const SizedBox(height: 50),
            error: (_, __) => const SizedBox(height: 50),
          ),
          
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.cardBackground,
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: AppColors.primary,
                                  ),
                                  child: const Icon(Icons.person, color: Color(0xFF111714)),
                                ),
                                const SizedBox(width: 12),
                                
                                Expanded(
                                  child: TextField(
                                    controller: _textController,
                                    maxLines: null,
                                    style: const TextStyle(
                                      color: AppColors.textPrimary,
                                      fontSize: 16,
                                    ),
                                    decoration: const InputDecoration(
                                      hintText: "What's happening?",
                                      hintStyle: TextStyle(
                                        color: Color(0xFF577563),
                                        fontSize: 16,
                                      ),
                                      border: InputBorder.none,
                                    ),
                                    onChanged: (value) {
                                      ref.read(tweetComposerProvider.notifier).updateContent(value);
                                    },
                                  ),
                                ),
                              ],
                            ),
                            
                            if (composerState.imagePaths.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: composerState.imagePaths.asMap().entries.map((entry) {
                                  return Stack(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Image.file(
                                          File(entry.value),
                                          width: 100,
                                          height: 100,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Positioned(
                                        top: 4,
                                        right: 4,
                                        child: GestureDetector(
                                          onTap: () {
                                            ref.read(tweetComposerProvider.notifier).removeImage(entry.key);
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: Colors.black54,
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: const Icon(
                                              Icons.close,
                                              color: AppColors.textPrimary,
                                              size: 16,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }).toList(),
                              ),
                            ],

                            if (composerState.scheduledTime != null) ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: AppColors.secondary,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.schedule, color: Color(0xFF38E07B), size: 16),
                                    const SizedBox(width: 8),
                                    Text(
                                      DateFormat('MMM d, y - h:mm a').format(composerState.scheduledTime!),
                                      style: const TextStyle(color: AppColors.textPrimary, fontSize: 14),
                                    ),
                                    const SizedBox(width: 8),
                                    GestureDetector(
                                      onTap: () {
                                        ref.read(tweetComposerProvider.notifier).clearSchedule();
                                      },
                                      child: const Icon(Icons.close, color: AppColors.textPrimary, size: 16),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        border: Border(top: BorderSide(color: Color(0xFF3D5245))),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              IconButton(
                                onPressed: _pickImage,
                                icon: const Icon(Icons.image, color: Color(0xFF9EB7A8), size: 20),
                              ),
                              IconButton(
                                onPressed: _pickScheduleTime,
                                icon: const Icon(Icons.schedule, color: Color(0xFF9EB7A8), size: 20),
                              ),
                            ],
                          ),
                          
                          Row(
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: characterCount > 280 
                                        ? Colors.red 
                                        : AppColors.textSecondary,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Center(
                                  child: Text(
                                    '${280 - characterCount}',
                                    style: TextStyle(
                                      color: characterCount > 280 
                                          ? Colors.red 
                                          : AppColors.textSecondary,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              ElevatedButton(
                                onPressed: isValid && !composerState.isLoading
                                    ? () async {
                                        final contentError = ValidationHelper.validateTweetContent(_textController.text);
                                        if (contentError != null) {
                                          SnackbarHelper.showError(context, contentError);
                                          return;
                                        }
                                        
                                        final scheduleError = ValidationHelper.validateScheduleTime(composerState.scheduledTime);
                                        if (scheduleError != null) {
                                          if (context.mounted) {
                                            SnackbarHelper.showError(context, scheduleError);
                                          }
                                          return;
                                        }
                                        
                                        final isOnline = await ref.read(connectivityStatusProvider.future);
                                        if (!isOnline) {
                                          if (context.mounted) {
                                            SnackbarHelper.showError(context, 'No internet connection');
                                          }
                                          return;
                                        }
                                        
                                        final accountId = activeAccount?.id ?? 1;
                                        await ref.read(tweetComposerProvider.notifier).postTweet(accountId);
                                        
                                        if (context.mounted) {
                                          if (composerState.error == null) {
                                            SnackbarHelper.showSuccess(
                                              context,
                                              composerState.isScheduled ? 'Tweet scheduled' : 'Tweet posted',
                                            );
                                            Navigator.pop(context);
                                          } else {
                                            SnackbarHelper.showError(context, composerState.error!);
                                          }
                                        }
                                      }
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.primary,
                                  foregroundColor: AppColors.background,
                                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  disabledBackgroundColor: AppColors.secondary,
                                ),
                                child: composerState.isLoading
                                    ? const SizedBox(
                                        width: 16,
                                        height: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: Color(0xFF111714),
                                        ),
                                      )
                                    : Text(
                                        composerState.isScheduled ? 'Schedule' : 'Post',
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

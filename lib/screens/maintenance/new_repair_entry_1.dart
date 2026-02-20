import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/repair_entry.dart';
import '../../providers/asset_provider.dart';
import '../../providers/maintenance_provider.dart';
import '../../providers/notification_provider.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';

class NewRepairEntry1 extends ConsumerStatefulWidget {
  const NewRepairEntry1({super.key});

  @override
  ConsumerState<NewRepairEntry1> createState() => _NewRepairEntry1State();
}

class _NewRepairEntry1State extends ConsumerState<NewRepairEntry1> {
  final _descriptionController = TextEditingController();
  final _costController = TextEditingController();
  final _laborHoursController = TextEditingController();
  String? _selectedAssetId;
  bool _isLoading = false;

  @override
  void dispose() {
    _descriptionController.dispose();
    _costController.dispose();
    _laborHoursController.dispose();
    super.dispose();
  }

  Future<void> _saveRepair() async {
    if (_selectedAssetId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an asset')),
      );
      return;
    }

    if (_descriptionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter description')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final repair = RepairEntry(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        assetId: _selectedAssetId!,
        date: DateTime.now(),
        description: _descriptionController.text.trim(),
        cost: _costController.text.isEmpty
            ? null
            : double.tryParse(_costController.text),
        laborHours: _laborHoursController.text.isEmpty
            ? null
            : double.tryParse(_laborHoursController.text),
        status: 'Completed',
        createdAt: DateTime.now(),
      );

      final repairRepo = ref.read(repairEntryRepositoryProvider);
      await repairRepo.createRepair(repair);

      // Show success notification
      final notificationService = ref.read(notificationServiceProvider);
      await notificationService.showNotification(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title: 'Repair Entry Created',
        body: 'Repair entry has been successfully recorded',
      );

      ref.invalidate(repairEntriesProvider);
      ref.invalidate(overdueTasksProvider);

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Repair entry created successfully')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final assetsAsync = ref.watch(assetsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 44, 16, 8),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                Expanded(
                  child: Text(
                    'New Repair Entry',
                    style: GoogleFonts.inter(
                      color: Colors.white,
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
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Asset',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  assetsAsync.when(
                    data: (assets) {
                      if (assets.isEmpty) {
                        return Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1C2127),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'No assets available',
                            style: GoogleFonts.inter(color: Colors.white70),
                          ),
                        );
                      }

                      return DropdownButtonFormField<String>(
                        initialValue: _selectedAssetId,
                        decoration: InputDecoration(
                          hintText: 'Select Asset',
                          hintStyle: GoogleFonts.inter(color: Colors.white54),
                          filled: true,
                          fillColor: const Color(0xFF1C2127),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        dropdownColor: const Color(0xFF1C2127),
                        style: GoogleFonts.inter(color: Colors.white),
                        items: assets
                            .map((asset) => DropdownMenuItem(
                                  value: asset.id,
                                  child: Text(asset.name),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() => _selectedAssetId = value);
                        },
                      );
                    },
                    loading: () => const CircularProgressIndicator(),
                    error: (error, stack) => Text(
                      'Error loading assets',
                      style: GoogleFonts.inter(color: Colors.red),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Description',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _descriptionController,
                    style: GoogleFonts.inter(color: Colors.white),
                    maxLines: 4,
                    decoration: InputDecoration(
                      hintText: 'Describe the repair work...',
                      hintStyle: GoogleFonts.inter(color: Colors.white54),
                      filled: true,
                      fillColor: const Color(0xFF1C2127),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: _costController,
                    labelText: 'Cost (\$)',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: _laborHoursController,
                    labelText: 'Labor Hours',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 32),
                  _isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : PrimaryButton(
                          text: 'Save Repair Entry',
                          onPressed: _saveRepair,
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

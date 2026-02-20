import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/asset.dart';
import '../../providers/asset_provider.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';

class AddEditAssetScreen extends ConsumerStatefulWidget {
  const AddEditAssetScreen({super.key});

  @override
  ConsumerState<AddEditAssetScreen> createState() =>
      _AddEditAssetScreenState();
}

class _AddEditAssetScreenState extends ConsumerState<AddEditAssetScreen> {
  final _nameController = TextEditingController();
  final _serialController = TextEditingController();
  final _manufacturerController = TextEditingController();
  final _modelController = TextEditingController();
  final _locationController = TextEditingController();
  String _selectedType = 'Machine';
  String _selectedStatus = 'Active';
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _serialController.dispose();
    _manufacturerController.dispose();
    _modelController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _saveAsset() async {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter asset name')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final asset = Asset(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text.trim(),
        type: _selectedType,
        status: _selectedStatus,
        serialNumber: _serialController.text.trim().isEmpty
            ? null
            : _serialController.text.trim(),
        manufacturer: _manufacturerController.text.trim().isEmpty
            ? null
            : _manufacturerController.text.trim(),
        model: _modelController.text.trim().isEmpty
            ? null
            : _modelController.text.trim(),
        location: _locationController.text.trim().isEmpty
            ? null
            : _locationController.text.trim(),
        createdAt: DateTime.now(),
      );

      final assetRepo = ref.read(assetRepositoryProvider);
      await assetRepo.createAsset(asset);

      ref.invalidate(assetsProvider);
      ref.invalidate(filteredAssetsProvider);

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Asset created successfully')),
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
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Asset', style: GoogleFonts.inter(color: Colors.white)),
        backgroundColor: const Color(0xFF111418),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextField(
              controller: _nameController,
              labelText: 'Asset Name *',
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _selectedType,
              decoration: InputDecoration(
                labelText: 'Type',
                labelStyle: GoogleFonts.inter(color: Colors.white70),
                filled: true,
                fillColor: const Color(0xFF22262B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
              dropdownColor: const Color(0xFF22262B),
              style: GoogleFonts.inter(color: Colors.white),
              items: ['Machine', 'Equipment', 'Tool', 'Vehicle', 'Other']
                  .map((type) => DropdownMenuItem(
                        value: type,
                        child: Text(type),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedType = value);
                }
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _selectedStatus,
              decoration: InputDecoration(
                labelText: 'Status',
                labelStyle: GoogleFonts.inter(color: Colors.white70),
                filled: true,
                fillColor: const Color(0xFF22262B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
              dropdownColor: const Color(0xFF22262B),
              style: GoogleFonts.inter(color: Colors.white),
              items: ['Active', 'Inactive', 'Maintenance', 'Retired']
                  .map((status) => DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedStatus = value);
                }
              },
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _serialController,
              labelText: 'Serial Number',
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _manufacturerController,
              labelText: 'Manufacturer',
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _modelController,
              labelText: 'Model',
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _locationController,
              labelText: 'Location',
            ),
            const SizedBox(height: 32),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : PrimaryButton(
                    text: 'Save Asset',
                    onPressed: _saveAsset,
                  ),
          ],
        ),
      ),
    );
  }
}

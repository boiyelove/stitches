import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/part.dart';
import '../../providers/inventory_provider.dart';
import '../../providers/notification_provider.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';

class AddNewPart extends ConsumerStatefulWidget {
  const AddNewPart({super.key});

  @override
  ConsumerState<AddNewPart> createState() => _AddNewPartState();
}

class _AddNewPartState extends ConsumerState<AddNewPart> {
  final _partNameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _reorderLevelController = TextEditingController();
  final _skuController = TextEditingController();
  final _costController = TextEditingController();
  final _locationController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _partNameController.dispose();
    _quantityController.dispose();
    _reorderLevelController.dispose();
    _skuController.dispose();
    _costController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _savePart() async {
    if (_partNameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter part name')),
      );
      return;
    }

    if (_quantityController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter quantity')),
      );
      return;
    }

    if (_reorderLevelController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter reorder level')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final part = Part(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _partNameController.text.trim(),
        quantity: int.parse(_quantityController.text),
        reorderLevel: int.parse(_reorderLevelController.text),
        sku: _skuController.text.trim().isEmpty
            ? null
            : _skuController.text.trim(),
        unitCost: _costController.text.isEmpty
            ? null
            : double.tryParse(_costController.text),
        location: _locationController.text.trim().isEmpty
            ? null
            : _locationController.text.trim(),
        createdAt: DateTime.now(),
      );

      final partRepo = ref.read(partRepositoryProvider);
      await partRepo.createPart(part);

      // Check if part is low stock and send notification
      if (part.quantity <= part.reorderLevel) {
        final notificationService = ref.read(notificationServiceProvider);
        await notificationService.showLowStockAlert(part.name, part.quantity);
      }

      ref.invalidate(partsProvider);
      ref.invalidate(lowStockPartsProvider);

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Part added successfully')),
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
                    'Add Part',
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
                  CustomTextField(
                    controller: _partNameController,
                    labelText: 'Part Name *',
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: _skuController,
                    labelText: 'SKU / Part Number',
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: _quantityController,
                    labelText: 'Quantity *',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: _reorderLevelController,
                    labelText: 'Reorder Level *',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: _costController,
                    labelText: 'Unit Cost (\$)',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  CustomTextField(
                    controller: _locationController,
                    labelText: 'Storage Location',
                  ),
                  const SizedBox(height: 32),
                  _isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : PrimaryButton(
                          text: 'Save Part',
                          onPressed: _savePart,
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

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auction_provider.dart';
import '../models/category.dart';
import '../utils/mock_data.dart';
import '../utils/app_colors.dart';

class EditAuctionScreen extends ConsumerStatefulWidget {
  const EditAuctionScreen({super.key});

  @override
  ConsumerState<EditAuctionScreen> createState() => _EditAuctionScreenState();
}

class _EditAuctionScreenState extends ConsumerState<EditAuctionScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _startingBidController;
  Category? _selectedCategory;

  @override
  void initState() {
    super.initState();
    final auction = ref.read(auctionNotifierProvider).selectedAuction;
    _titleController = TextEditingController(text: auction?.title ?? '');
    _descriptionController = TextEditingController(text: auction?.description ?? '');
    _startingBidController = TextEditingController(text: auction?.startingBid.toStringAsFixed(0) ?? '');
    _selectedCategory = auction?.category;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _startingBidController.dispose();
    super.dispose();
  }

  Future<void> _updateAuction() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a category')),
      );
      return;
    }

    final auction = ref.read(auctionNotifierProvider).selectedAuction;
    if (auction == null) return;

    ref.read(auctionNotifierProvider.notifier).setLoading(true);
    await Future.delayed(const Duration(seconds: 1));

    final updatedAuction = auction;
    ref.read(auctionNotifierProvider.notifier).updateAuction(updatedAuction);
    ref.read(auctionNotifierProvider.notifier).setLoading(false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Auction updated successfully!')),
      );
      Navigator.pop(context);
    }
  }

  Future<void> _deleteAuction() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Auction'),
        content: const Text('Are you sure you want to delete this auction? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final auction = ref.read(auctionNotifierProvider).selectedAuction;
    if (auction == null) return;

    ref.read(auctionNotifierProvider.notifier).removeAuction(auction.id);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Auction deleted')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auctionState = ref.watch(auctionNotifierProvider);
    final auction = auctionState.selectedAuction;

    if (auction == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Edit Auction')),
        body: const Center(child: Text('No auction selected')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
                  ),
                  const Expanded(
                    child: Text(
                      'Edit Auction',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  IconButton(
                    onPressed: _deleteAuction,
                    icon: const Icon(Icons.delete, color: Colors.red),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: _titleController,
                        decoration: InputDecoration(
                          labelText: 'Item Name',
                          filled: true,
                          fillColor: AppColors.surface,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(16),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter item name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _descriptionController,
                        maxLines: 6,
                        decoration: InputDecoration(
                          labelText: 'Description',
                          filled: true,
                          fillColor: AppColors.surface,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(16),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter description';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<Category>(
                        decoration: InputDecoration(
                          labelText: 'Category',
                          filled: true,
                          fillColor: AppColors.surface,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(16),
                        ),
                        initialValue: _selectedCategory,
                        items: MockData.categories
                            .where((c) => c.name != 'All')
                            .map((category) => DropdownMenuItem(
                                  value: category,
                                  child: Text(category.name),
                                ))
                            .toList(),
                        onChanged: (value) => setState(() => _selectedCategory = value),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _startingBidController,
                        keyboardType: TextInputType.number,
                        enabled: false,
                        decoration: InputDecoration(
                          labelText: 'Starting Bid (Cannot be changed)',
                          filled: true,
                          fillColor: AppColors.border,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(16),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Auction Stats',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textDark),
                            ),
                            const SizedBox(height: 8),
                            Text('Current Bid: \$${auction.currentBid.toStringAsFixed(0)}'),
                            Text('Total Bids: ${auction.bidCount}'),
                            Text('Status: ${auction.status}'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: auctionState.isLoading ? null : _updateAuction,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: auctionState.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        )
                      : const Text(
                          'Update Auction',
                          style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

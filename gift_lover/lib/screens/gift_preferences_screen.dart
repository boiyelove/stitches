import 'package:flutter/material.dart';

class GiftPreferencesScreen extends StatefulWidget {
  const GiftPreferencesScreen({super.key});

  @override
  State<GiftPreferencesScreen> createState() => _GiftPreferencesScreenState();
}

class _GiftPreferencesScreenState extends State<GiftPreferencesScreen> {
  final List<String> selectedCategories = ['Electronics', 'Books'];
  final List<String> wishlistItems = [
    'Wireless Headphones',
    'Coffee Maker',
    'Best Seller Novel',
    'Fitness Tracker',
  ];

  final List<String> categories = [
    'Electronics',
    'Fashion',
    'Home & Garden',
    'Books',
    'Sports',
    'Beauty',
    'Toys & Games',
    'Food & Beverages',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FBFA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8FBFA),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF0E1A13)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Gift Preferences',
          style: TextStyle(
            color: Color(0xFF0E1A13),
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPreferencesSection(),
            const SizedBox(height: 24),
            _buildWishlistSection(),
            const SizedBox(height: 24),
            _buildBudgetSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildPreferencesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Preferred Categories',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0E1A13),
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Select categories you\'re interested in receiving as gifts',
          style: TextStyle(
            color: Color(0xFF6B7280),
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: categories.map((category) {
            final isSelected = selectedCategories.contains(category);
            return GestureDetector(
              onTap: () {
                setState(() {
                  if (isSelected) {
                    selectedCategories.remove(category);
                  } else {
                    selectedCategories.add(category);
                  }
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF38E07B) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF38E07B)
                        : Colors.grey.shade300,
                  ),
                ),
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF6B7280),
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildWishlistSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'My Wishlist',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0E1A13),
              ),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add Item'),
              style: TextButton.styleFrom(
                foregroundColor: const Color(0xFF38E07B),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Items you\'d love to receive as gifts',
          style: TextStyle(
            color: Color(0xFF6B7280),
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 16),
        ...wishlistItems.map((item) => _buildWishlistItem(item)),
      ],
    );
  }

  Widget _buildWishlistItem(String item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF38E07B).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.favorite,
              color: Color(0xFF38E07B),
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              item,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Color(0xFF0E1A13),
              ),
            ),
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: Color(0xFF6B7280)),
            onSelected: (value) {
              if (value == 'remove') {
                setState(() {
                  wishlistItems.remove(item);
                });
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Text('Edit'),
              ),
              const PopupMenuItem(
                value: 'remove',
                child: Text('Remove'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBudgetSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Gift Budget Preferences',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF0E1A13),
            ),
          ),
          const SizedBox(height: 16),
          _buildBudgetRange('Under \$25', false),
          _buildBudgetRange('\$25 - \$50', true),
          _buildBudgetRange('\$50 - \$100', true),
          _buildBudgetRange('\$100 - \$200', false),
          _buildBudgetRange('Over \$200', false),
          const SizedBox(height: 16),
          const Text(
            'This helps gift senders choose appropriate gifts within your comfort range.',
            style: TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBudgetRange(String range, bool isSelected) {
    return CheckboxListTile(
      value: isSelected,
      onChanged: (bool? value) {},
      title: Text(
        range,
        style: const TextStyle(
          color: Color(0xFF0E1A13),
          fontWeight: FontWeight.w500,
        ),
      ),
      activeColor: const Color(0xFF38E07B),
      contentPadding: EdgeInsets.zero,
      controlAffinity: ListTileControlAffinity.leading,
    );
  }
}

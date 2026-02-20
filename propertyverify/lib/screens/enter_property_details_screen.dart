import 'package:flutter/material.dart';
import 'cart_review_screen.dart';

class EnterPropertyDetailsScreen extends StatefulWidget {
  const EnterPropertyDetailsScreen({super.key});

  @override
  State<EnterPropertyDetailsScreen> createState() => _EnterPropertyDetailsScreenState();
}

class _EnterPropertyDetailsScreenState extends State<EnterPropertyDetailsScreen> {
  final _addressController = TextEditingController();
  final _parcelController = TextEditingController();
  final _ownerController = TextEditingController();

  @override
  void dispose() {
    _addressController.dispose();
    _parcelController.dispose();
    _ownerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FBFA),
      body: Column(
        children: [
          // Header
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF0E1A13),
                      size: 24,
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'Property Details',
                      style: TextStyle(
                        color: Color(0xFF0E1A13),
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
          ),
          
          // Form fields
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  _buildTextField(
                    label: 'Property Address',
                    placeholder: 'Enter address',
                    controller: _addressController,
                  ),
                  const SizedBox(height: 24),
                  _buildTextField(
                    label: 'Parcel Number',
                    placeholder: 'Enter parcel number',
                    controller: _parcelController,
                  ),
                  const SizedBox(height: 24),
                  _buildTextField(
                    label: 'Owner Name',
                    placeholder: 'Enter owner name',
                    controller: _ownerController,
                  ),
                ],
              ),
            ),
          ),
          
          // Next button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CartReviewScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF38E07B),
                  foregroundColor: const Color(0xFF0E1A13),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Next',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String placeholder,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF0E1A13),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: const TextStyle(
              color: Color(0xFF51946C),
            ),
            filled: true,
            fillColor: const Color(0xFFE8F2EC),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
          style: const TextStyle(
            color: Color(0xFF0E1A13),
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}

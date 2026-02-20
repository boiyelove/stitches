import 'package:flutter/material.dart';
import 'order_confirmation_screen.dart';

class PaymentProcessingScreen extends StatefulWidget {
  const PaymentProcessingScreen({super.key});

  @override
  State<PaymentProcessingScreen> createState() => _PaymentProcessingScreenState();
}

class _PaymentProcessingScreenState extends State<PaymentProcessingScreen> {
  @override
  void initState() {
    super.initState();
    // Simulate payment processing
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const OrderConfirmationScreen(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF122118),
      appBar: AppBar(
        backgroundColor: const Color(0xFF122118),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Order Tracking',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Estimated Delivery Time
            const Column(
              children: [
                Text(
                  'Estimated Delivery Time',
                  style: TextStyle(
                    color: Color(0xFF96C5A9),
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '10:30 PM',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Map Container
            Container(
              height: 250,
              decoration: BoxDecoration(
                color: const Color(0xFF264532),
                borderRadius: BorderRadius.circular(12),
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1524661135-423995f22d0b?w=400'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Order Status Steps
            Expanded(
              child: Column(
                children: [
                  _buildStatusStep(
                    'Order Confirmed',
                    'Your order has been placed',
                    true,
                    true,
                  ),
                  _buildStatusStep(
                    'Preparing',
                    'Restaurant is preparing your food',
                    true,
                    false,
                  ),
                  _buildStatusStep(
                    'On the way',
                    'Driver is coming to pick up your order',
                    false,
                    false,
                  ),
                  _buildStatusStep(
                    'Delivered',
                    'Order will be delivered soon',
                    false,
                    false,
                  ),
                ],
              ),
            ),
            
            // Contact Driver Button
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF38E07B),
                    foregroundColor: const Color(0xFF122118),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    'Contact Driver',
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
      ),
    );
  }

  Widget _buildStatusStep(String title, String subtitle, bool isCompleted, bool isActive) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isCompleted 
                      ? const Color(0xFF38E07B)
                      : isActive 
                          ? const Color(0xFF38E07B).withValues(alpha: 0.3)
                          : Colors.grey.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                ),
                child: isCompleted
                    ? const Icon(
                        Icons.check,
                        color: Color(0xFF122118),
                        size: 20,
                      )
                    : isActive
                        ? Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              color: Color(0xFF38E07B),
                              shape: BoxShape.circle,
                            ),
                          )
                        : null,
              ),
              if (title != 'Delivered')
                Container(
                  width: 2,
                  height: 40,
                  color: isCompleted 
                      ? const Color(0xFF38E07B)
                      : Colors.grey.withValues(alpha: 0.3),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: isCompleted || isActive ? Colors.white : Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: isCompleted || isActive ? Colors.grey : Colors.grey.withValues(alpha: 0.6),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

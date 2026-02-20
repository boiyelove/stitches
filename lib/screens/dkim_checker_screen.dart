import 'package:flutter/material.dart';
import 'dkim_results_screen.dart';

class DkimCheckerScreen extends StatefulWidget {
  const DkimCheckerScreen({super.key});

  @override
  State<DkimCheckerScreen> createState() => _DkimCheckerScreenState();
}

class _DkimCheckerScreenState extends State<DkimCheckerScreen> {
  final _domainController = TextEditingController();
  final _selectorController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111A22),
      appBar: AppBar(
        backgroundColor: const Color(0xFF111A22),
        foregroundColor: Colors.white,
        title: const Text('DKIM Checker', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 32),
            _buildTextField('Domain Name', _domainController, 'e.g. yourcompany.com'),
            const SizedBox(height: 24),
            _buildTextField('Selector', _selectorController, 'e.g. google'),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _checkDkim,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1173D4),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Check DKIM', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 48),
            const Text(
              'How to use',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF233648),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Enter the domain name and selector to check for a DKIM record. The selector is a name used to locate the public key in the domain\'s DNS records.',
                    style: TextStyle(color: Color(0xFF94A3B8), fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Example:',
                    style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF111A22),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Domain: yourcompany.com',
                          style: TextStyle(color: Color(0xFF94A3B8), fontFamily: 'monospace', fontSize: 12),
                        ),
                        Text(
                          'Selector: google',
                          style: TextStyle(color: Color(0xFF94A3B8), fontFamily: 'monospace', fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'This will look for a TXT record at google._domainkey.yourcompany.com',
                    style: TextStyle(color: Color(0xFF64748B), fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFF64748B)),
            filled: true,
            fillColor: const Color(0xFF233648),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF1173D4), width: 2),
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }

  void _checkDkim() async {
    if (_domainController.text.isEmpty || _selectorController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both domain and selector')),
      );
      return;
    }
    
    // Show loading
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(color: Color(0xFF1173D4)),
      ),
    );

    // Simulate DKIM check
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      Navigator.pop(context); // Close loading dialog
      
      // Simulate results
      final results = {
        'valid': true,
        'message': 'DKIM record found and valid',
        'domain': _domainController.text,
        'selector': _selectorController.text,
        'responseTime': 156,
        'timestamp': DateTime.now().toString().substring(0, 19),
        'record': 'v=DKIM1; k=rsa; p=MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEA1234567890abcdef...',
      };

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DkimResultsScreen(results: results),
        ),
      );
    }
  }
}

import 'package:flutter/material.dart';
import 'smtp_results_screen.dart';

class SmtpTestScreen extends StatefulWidget {
  const SmtpTestScreen({super.key});

  @override
  State<SmtpTestScreen> createState() => _SmtpTestScreenState();
}

class _SmtpTestScreenState extends State<SmtpTestScreen> {
  final _smtpController = TextEditingController();
  final _portController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _recipientController = TextEditingController();
  
  String _generatedEmail = 'unique_string_12345\n2024-03-15 10:30:00';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827),
      appBar: AppBar(
        backgroundColor: const Color(0xFF111827),
        foregroundColor: Colors.white,
        title: const Text('SMTP Test', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextField('SMTP Server', _smtpController, 'smtp.example.com'),
                  const SizedBox(height: 16),
                  _buildTextField('Port', _portController, '587'),
                  const SizedBox(height: 16),
                  _buildTextField('Username', _usernameController, 'user@example.com'),
                  const SizedBox(height: 16),
                  _buildTextField('Password', _passwordController, '••••••••', isPassword: true),
                  const SizedBox(height: 16),
                  _buildTextField('Recipient Email', _recipientController, 'recipient@example.com'),
                  const SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1F2937),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Generated Email Body:',
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _generatedEmail,
                          style: const TextStyle(
                            color: Colors.white,
                            fontFamily: 'monospace',
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: const Color(0xFF111827),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton.icon(
                    onPressed: _generateTestEmail,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Generate Test Email'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF374151),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: _clearFields,
                          icon: const Icon(Icons.clear),
                          label: const Text('Clear Fields'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF374151),
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton.icon(
                          onPressed: _sendTestEmail,
                          icon: const Icon(Icons.send),
                          label: const Text('Send Test Email'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF1173D4),
                            foregroundColor: Colors.white,
                          ),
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
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, String hint, {bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          obscureText: isPassword,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: const Color(0xFF1F2937),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF374151)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF374151)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Color(0xFF1173D4)),
            ),
          ),
        ),
      ],
    );
  }

  void _generateTestEmail() {
    setState(() {
      _generatedEmail = 'unique_string_${DateTime.now().millisecondsSinceEpoch}\n${DateTime.now().toString().substring(0, 19)}';
    });
  }

  void _clearFields() {
    _smtpController.clear();
    _portController.clear();
    _usernameController.clear();
    _passwordController.clear();
    _recipientController.clear();
  }

  void _sendTestEmail() async {
    if (_smtpController.text.isEmpty || _portController.text.isEmpty || 
        _usernameController.text.isEmpty || _passwordController.text.isEmpty ||
        _recipientController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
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

    // Simulate SMTP test
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      Navigator.pop(context); // Close loading dialog
      
      // Simulate test results
      final results = {
        'success': true,
        'message': 'Email sent successfully to ${_recipientController.text}',
        'server': _smtpController.text,
        'port': int.tryParse(_portController.text) ?? 587,
        'username': _usernameController.text,
        'responseTime': 245,
        'timestamp': DateTime.now().toString().substring(0, 19),
        'error': null,
      };

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SmtpResultsScreen(testResults: results),
        ),
      );
    }
  }
}

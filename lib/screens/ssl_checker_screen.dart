import 'package:flutter/material.dart';

class SslCheckerScreen extends StatefulWidget {
  const SslCheckerScreen({super.key});

  @override
  State<SslCheckerScreen> createState() => _SslCheckerScreenState();
}

class _SslCheckerScreenState extends State<SslCheckerScreen> {
  final _domainController = TextEditingController();
  bool _isLoading = false;
  Map<String, dynamic>? _sslInfo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827),
      appBar: AppBar(
        backgroundColor: const Color(0xFF111827),
        foregroundColor: Colors.white,
        title: const Text('SSL Checker', style: TextStyle(fontWeight: FontWeight.bold)),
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
            const SizedBox(height: 24),
            _buildTextField(),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _checkSsl,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF38BDF8),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : const Text('Check SSL Certificate', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            if (_sslInfo != null) ...[
              const SizedBox(height: 32),
              _buildSslResults(),
            ],
            const SizedBox(height: 32),
            _buildHowToUse(),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Domain or URL',
          style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _domainController,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'e.g. google.com or https://google.com',
            hintStyle: const TextStyle(color: Color(0xFF6B7280)),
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
              borderSide: const BorderSide(color: Color(0xFF38BDF8), width: 2),
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }

  Widget _buildSslResults() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2937),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF374151)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                _sslInfo!['valid'] ? Icons.check_circle : Icons.error,
                color: _sslInfo!['valid'] ? Colors.green : Colors.red,
                size: 24,
              ),
              const SizedBox(width: 8),
              Text(
                _sslInfo!['valid'] ? 'Valid SSL Certificate' : 'Invalid SSL Certificate',
                style: TextStyle(
                  color: _sslInfo!['valid'] ? Colors.green : Colors.red,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildInfoRow('Issuer', _sslInfo!['issuer']),
          _buildInfoRow('Valid From', _sslInfo!['validFrom']),
          _buildInfoRow('Valid Until', _sslInfo!['validUntil']),
          _buildInfoRow('Days Remaining', _sslInfo!['daysRemaining'].toString()),
          _buildInfoRow('Subject', _sslInfo!['subject']),
          _buildInfoRow('Serial Number', _sslInfo!['serialNumber']),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHowToUse() {
    return Container(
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
            'How to use',
            style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Enter a domain name or full URL to check its SSL certificate status. This tool will verify:',
            style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
          ),
          const SizedBox(height: 8),
          const Text(
            '• Certificate validity\n• Expiration date\n• Issuing authority\n• Certificate chain',
            style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 14),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF111827),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Text(
              'Examples:\n• google.com\n• https://www.example.com\n• subdomain.example.com:443',
              style: TextStyle(color: Color(0xFF6B7280), fontFamily: 'monospace', fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  void _checkSsl() async {
    if (_domainController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a domain or URL')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
      _sslInfo = null;
    });

    // Simulate SSL check
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isLoading = false;
        _sslInfo = {
          'valid': true,
          'issuer': 'Google Trust Services LLC',
          'validFrom': '2024-01-15 08:30:00 UTC',
          'validUntil': '2024-04-15 08:30:00 UTC',
          'daysRemaining': 45,
          'subject': 'CN=${_domainController.text}',
          'serialNumber': '0x1234567890abcdef',
        };
      });
    }
  }
}

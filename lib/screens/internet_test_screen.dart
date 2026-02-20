import 'package:flutter/material.dart';
import 'dart:math' as math;

class InternetTestScreen extends StatefulWidget {
  const InternetTestScreen({super.key});

  @override
  State<InternetTestScreen> createState() => _InternetTestScreenState();
}

class _InternetTestScreenState extends State<InternetTestScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  bool _isTesting = false;
  double _progress = 0.0;
  String _status = 'Ready to test';
  String _speed = '0 Mbps';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  String _downloadSpeed = '0 Mbps';
  String _uploadSpeed = '0 Mbps';
  String _ping = '0 ms';
  String _jitter = '0 ms';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        title: const Text('Network Test', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CustomPaint(
                          size: const Size(200, 200),
                          painter: CircularProgressPainter(_progress),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _speed,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _status,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 48),
                  SizedBox(
                    width: 200,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _isTesting ? null : _startTest,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1173D4),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                      ),
                      child: Text(
                        _isTesting ? 'Testing...' : 'Start Test',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                _buildInfoRow('Download', _downloadSpeed),
                const SizedBox(height: 12),
                _buildInfoRow('Upload', _uploadSpeed),
                const SizedBox(height: 12),
                _buildInfoRow('Ping', _ping),
                const SizedBox(height: 12),
                _buildInfoRow('Jitter', _jitter),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.grey, fontSize: 16),
        ),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }

  void _startTest() async {
    setState(() {
      _isTesting = true;
      _progress = 0.0;
      _status = 'Connecting...';
      _speed = '0 Mbps';
      _downloadSpeed = '0 Mbps';
      _uploadSpeed = '0 Mbps';
      _ping = '0 ms';
      _jitter = '0 ms';
    });

    // Simulate network test with different phases
    for (int i = 0; i <= 100; i += 2) {
      await Future.delayed(const Duration(milliseconds: 80));
      if (mounted) {
        setState(() {
          _progress = i / 100;
          
          if (i < 25) {
            _status = 'Testing download speed...';
            final currentSpeed = (i * 4.2).toStringAsFixed(1);
            _speed = '$currentSpeed Mbps';
            _downloadSpeed = '$currentSpeed Mbps';
          } else if (i < 50) {
            _status = 'Testing upload speed...';
            final currentSpeed = ((i - 25) * 2.8).toStringAsFixed(1);
            _speed = '$currentSpeed Mbps';
            _uploadSpeed = '$currentSpeed Mbps';
          } else if (i < 75) {
            _status = 'Testing latency...';
            _speed = '${(75 + (i - 50) * 0.8).toStringAsFixed(1)} Mbps';
            _ping = '${(50 - (i - 50) * 0.8).toStringAsFixed(0)} ms';
          } else {
            _status = 'Testing jitter...';
            _speed = '${(95 + (i - 75) * 0.2).toStringAsFixed(1)} Mbps';
            _jitter = '${((i - 75) * 0.12).toStringAsFixed(1)} ms';
          }
        });
      }
    }

    if (mounted) {
      setState(() {
        _isTesting = false;
        _status = 'Test completed';
        _speed = '98.5 Mbps';
        _downloadSpeed = '105.2 Mbps';
        _uploadSpeed = '68.7 Mbps';
        _ping = '28 ms';
        _jitter = '3.2 ms';
      });
    }
  }
}

class CircularProgressPainter extends CustomPainter {
  final double progress;

  CircularProgressPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;

    // Background circle
    final backgroundPaint = Paint()
      ..color = const Color(0xFF324D67)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(center, radius, backgroundPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = const Color(0xFF1173D4)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final sweepAngle = 2 * math.pi * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      sweepAngle,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

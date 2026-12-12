import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'carinputui.dart';

class Splashscreenui extends StatefulWidget {
  const Splashscreenui({super.key});

  @override
  State<Splashscreenui> createState() => _SplashscreenuiState();
}

class _SplashscreenuiState extends State<Splashscreenui> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const Carinputui()),
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: carNavy,
        body: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(carImage, width: 176, height: 176),
                    const SizedBox(height: 20),
                    const Text(
                      'คำนวณงวดรถ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Text(
                      'CAR INSTALLMENTS',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    const SizedBox(height: 16),
                    const SizedBox.square(
                      dimension: 32,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 3,
                        semanticsLabel: 'กำลังโหลด',
                      ),
                    ),
                  ],
                ),
              ),
              const Positioned(
                left: 12,
                right: 12,
                bottom: 22,
                child: Text(
                  'Created by 6952D10009 Tanapoom\nSoutheast Asia University',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF9EA5BC), fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

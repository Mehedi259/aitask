// lib/presentation/screens/splash/splash.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routes/route_path.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToLogin();
  }

  Future<void> _navigateToLogin() async {
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) {
      context.goNamed(RoutePath.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Screen size responsive
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;
    final logoSize = isSmallScreen ? 150.0 : (size.width * 0.42).clamp(160.0, 200.0);

    return Scaffold(
      backgroundColor: const Color(0xFFE6F5FB),
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo Container - Responsive
                  Container(
                    width: logoSize,
                    height: logoSize,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(32),
                      child: Stack(
                        children: [
                          // Icon/Logo
                          Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [

                                Image.asset(
                                  'assets/icons/splashLogo.png',
                                  width: logoSize * 0.8,
                                  height: logoSize * 0.8,
                                  fit: BoxFit.cover,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
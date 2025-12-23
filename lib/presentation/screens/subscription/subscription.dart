// lib/presentation/screens/subscription/subscription.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routes/route_path.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final isSmallScreen = width < 360;

    // Responsive values
    final horizontalPadding = width > 600 ? 32.0 : 16.0;
    final maxContentWidth = 402.0;

    return Scaffold(
      backgroundColor: const Color(0xFFE7F5FB), // Figma exact color
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxContentWidth),
              child: Column(
                children: [
                  SizedBox(height: isSmallScreen ? 10 : 20),

                  // Free Plan Card - Figma exact
                  _buildFreePlanCard(context),

                  SizedBox(height: isSmallScreen ? 20 : 24),

                  // Pro Plan Card with Banner - Figma exact
                  _buildProPlanCard(context),

                  SizedBox(height: isSmallScreen ? 30 : 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFreePlanCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          width: 1,
          color: Colors.black.withOpacity(0.10),
        ),
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
            color: Color(0x28000000),
            blurRadius: 6,
            offset: Offset(0, 3),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Column(
        children: [
          // Title & Price Section
          Column(
            children: [
              const Text(
                'Free',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF111928),
                  fontSize: 24,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w600,
                  height: 1,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                '\$0',
                style: TextStyle(
                  color: Color(0xFF111928),
                  fontSize: 48,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w800,
                  height: 1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Forever',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFF6B7280),
                  fontSize: 16,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.50,
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          // Features List
          Column(
            children: [
              _buildFeature('Create tasks & assaignments', true),
              const SizedBox(height: 16),
              _buildFeature('Basic calender view', true),
              const SizedBox(height: 16),
              _buildFeature('Up to 3 subjects', true),
              const SizedBox(height: 16),
              _buildFeature('Up to 20 tasks/month', true),
              const SizedBox(height: 16),
              _buildFeature('Limited AI suggestions', true),
              const SizedBox(height: 16),
              _buildFeature('Basic reminder', true),
              const SizedBox(height: 16),
              _buildFeature('Notes (limited storage)', true),
            ],
          ),

          const SizedBox(height: 32),

          // Continue Button
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF1F2A37),
              borderRadius: BorderRadius.circular(8),
            ),
            child: InkWell(
              onTap: () => context.goNamed(RoutePath.home),
              child: const Center(
                child: Text(
                  'Continue Free',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w500,
                    height: 1.50,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProPlanCard(BuildContext context) {
    return Column(
      children: [
        // Yellow Banner - Figma exact
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: Color(0xFFFFE591),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child: const Text(
            'Save 35% with yearly plan',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              height: 1.05,
            ),
          ),
        ),

        // Pro Plan Card with Gradient
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment(0.50, 0.00),
              end: Alignment(0.50, 1.00),
              colors: [Color(0xFF6661DC), Color(0xFFA681FF)],
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(8),
              bottomRight: Radius.circular(8),
            ),
            boxShadow: [
              BoxShadow(
                color: Color(0x28000000),
                blurRadius: 6,
                offset: Offset(0, 3),
                spreadRadius: 0,
              ),
            ],
          ),
          child: Column(
            children: [
              // Title & Price Section
              Column(
                children: [
                  const Text(
                    'Pro',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text.rich(
                    TextSpan(
                      children: [
                        const TextSpan(
                          text: '\$4.99 ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 48,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w800,
                            height: 1,
                          ),
                        ),
                        TextSpan(
                          text: '/month',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w600,
                            height: 2.67,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'or \$39/year',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.90),
                      fontSize: 16,
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      height: 1.50,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Features List
              Column(
                children: [
                  _buildFeature('Ultimate tasks & assaignments', false),
                  const SizedBox(height: 16),
                  _buildFeature('Ultimate AI planning', false),
                  const SizedBox(height: 16),
                  _buildFeature('Smart Daily & Weekly schedules', false),
                  const SizedBox(height: 16),
                  _buildFeature('Advanced reminder', false),
                  const SizedBox(height: 16),
                  _buildFeature('Calender auto-sync', false),
                  const SizedBox(height: 16),
                  _buildFeature('Priority customer support', false),
                  const SizedBox(height: 16),
                  _buildFeature('Notes + file uploads ( up to 10 gb)', false),
                ],
              ),

              const SizedBox(height: 32),

              // Upgrade Button
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C60E4),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x19000000),
                      blurRadius: 6,
                      offset: Offset(0, 3),
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: InkWell(
                  onTap: () => context.goNamed(RoutePath.home),
                  child: const Center(
                    child: Text(
                      'Upgrade to Pro',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                        height: 1.50,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFeature(String text, bool isDark) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Checkbox Icon - Use assets icon
        SizedBox(
          width: 16,
          height: 16,
          child: Image.asset(
            isDark
                ? 'assets/icons/check_dark.png'
                : 'assets/icons/check_light.png',
            width: 16,
            height: 16,
            errorBuilder: (context, error, stackTrace) {
              // Fallback icon
              return Icon(
                Icons.check_circle,
                size: 16,
                color: isDark ? const Color(0xFF4BB485) : Colors.white,
              );
            },
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: isDark ? const Color(0xFF111928) : Colors.white,
              fontSize: 16,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w400,
              height: 1.50,
            ),
          ),
        ),
      ],
    );
  }
}
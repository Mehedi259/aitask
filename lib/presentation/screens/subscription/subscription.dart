// lib/presentation/screens/subscription/subscription.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routes/route_path.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    const maxContentWidth = 420.0;
    final horizontalPadding = width * 0.06;

    return Scaffold(
      backgroundColor: const Color(0xFFE8F4F8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: maxContentWidth),
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // Free Plan Card
                  _buildFreePlanCard(context),

                  const SizedBox(height: 16),

                  // Yearly Plan Banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF59D),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Save 35% with yearly plan',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Pro Plan Card
                  _buildProPlanCard(context),

                  const SizedBox(height: 40),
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
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Free',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('\$', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              SizedBox(width: 4),
              Text('0', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, height: 1)),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Forever',
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 24),

          // Features
          _buildFeature('Create tasks & assignments', true),
          _buildFeature('Basic calender view', true),
          _buildFeature('Up to 3 subjects', true),
          _buildFeature('Up to 20 tasks/month', true),
          _buildFeature('Limited AI suggestions', true),
          _buildFeature('Basic reminder', true),
          _buildFeature('Notes (limited storage)', true),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () => context.goNamed(RoutePath.home),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2C3E50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Continue Free',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProPlanCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF7B68EE), Color(0xFF9B7EDE)],
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF7B68EE).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Pro',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('\$', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(width: 4),
              const Text('4.99', style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white, height: 1)),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  '/month',
                  style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.9)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text('or \$39/year', style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.9))),
          const SizedBox(height: 24),

          _buildFeature('Ultimate tasks & assignments', false),
          _buildFeature('Ultimate AI planning', false),
          _buildFeature('Smart Daily & Weekly schedules', false),
          _buildFeature('Advanced reminder', false),
          _buildFeature('Calender auto-sync', false),
          _buildFeature('Priority customer support', false),
          _buildFeature('Notes + file uploads ( up to 10 gb)', false),

          const SizedBox(height: 24),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: () => context.goNamed(RoutePath.home),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5B4FBD),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 0,
              ),
              child: const Text(
                'Upgrade to Pro',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeature(String text, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            Icons.check,
            size: 20,
            color: isDark ? const Color(0xFF5BA896) : Colors.white.withOpacity(0.9),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                color: isDark ? Colors.black87 : Colors.white.withOpacity(0.95),
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

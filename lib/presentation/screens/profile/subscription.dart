// lib/presentation/screens/settings/subscription.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SubscriptionScreenProfile extends StatelessWidget {
  const SubscriptionScreenProfile({super.key});

  double wp(BuildContext context, double percent) =>
      MediaQuery.of(context).size.width * percent / 100;

  double hp(BuildContext context, double percent) =>
      MediaQuery.of(context).size.height * percent / 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Subscription',
          style: TextStyle(
            fontSize: wp(context, 5),
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(wp(context, 5)),
        child: Column(
          children: [
            // Free Plan
            Container(
              padding: EdgeInsets.all(wp(context, 6)),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(wp(context, 5)),
              ),
              child: Column(
                children: [
                  Text(
                    'Free',
                    style: TextStyle(
                      fontSize: wp(context, 5.5),
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: hp(context, 1)),
                  Text(
                    '\$0',
                    style: TextStyle(
                      fontSize: wp(context, 12),
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    'Forever',
                    style: TextStyle(
                      fontSize: wp(context, 4),
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: hp(context, 3)),
                  _buildFeature('Create tasks & assaignments'),
                  _buildFeature('Basic calender view'),
                  _buildFeature('Up to 3 subjects'),
                  _buildFeature('Up to 20 tasks/month'),
                  _buildFeature('Limited AI suggestions'),
                  _buildFeature('Basic reminder'),
                  _buildFeature('Notes (limited storage)'),
                  SizedBox(height: hp(context, 3)),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black87,
                        padding: EdgeInsets.symmetric(vertical: hp(context, 2)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(wp(context, 3)),
                        ),
                      ),
                      child: Text(
                        'Continue Free',
                        style: TextStyle(
                          fontSize: wp(context, 4.2),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: hp(context, 3)),

            // Save banner
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: wp(context, 4),
                vertical: hp(context, 1.5),
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF4CC),
                borderRadius: BorderRadius.circular(wp(context, 2)),
              ),
              child: Text(
                'Save 35% with yearly plan',
                style: TextStyle(
                  fontSize: wp(context, 4),
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),

            SizedBox(height: hp(context, 2)),

            // Pro Plan
            Container(
              padding: EdgeInsets.all(wp(context, 6)),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF8B7FE8), Color(0xFF7B6FD8)],
                ),
                borderRadius: BorderRadius.circular(wp(context, 5)),
              ),
              child: Column(
                children: [
                  Text(
                    'Pro',
                    style: TextStyle(
                      fontSize: wp(context, 5.5),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: hp(context, 1)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '\$4.99',
                        style: TextStyle(
                          fontSize: wp(context, 12),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: hp(context, 1.5)),
                        child: Text(
                          '/month',
                          style: TextStyle(
                            fontSize: wp(context, 4.5),
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'or \$39/year',
                    style: TextStyle(
                      fontSize: wp(context, 4),
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                  SizedBox(height: hp(context, 3)),
                  _buildFeature('Ultimate tasks & assaignments', isWhite: true),
                  _buildFeature('Ultimate AI planning', isWhite: true),
                  _buildFeature('Smart Daily & Weekly schedules', isWhite: true),
                  _buildFeature('Advanced reminder', isWhite: true),
                  _buildFeature('Calender auto-sync', isWhite: true),
                  _buildFeature('Priority customer support', isWhite: true),
                  _buildFeature('Notes + file uploads ( up to 10 gb)', isWhite: true),
                  SizedBox(height: hp(context, 3)),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5BA896),
                        padding: EdgeInsets.symmetric(vertical: hp(context, 2)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(wp(context, 3)),
                        ),
                      ),
                      child: Text(
                        'Upgrade to Pro',
                        style: TextStyle(
                          fontSize: wp(context, 4.2),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeature(String text, {bool isWhite = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            Icons.check,
            color: isWhite ? Colors.white : const Color(0xFF5BA896),
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 15,
                color: isWhite ? Colors.white : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
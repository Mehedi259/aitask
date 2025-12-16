// lib/presentation/screens/support_help/support_help.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routes/route_path.dart';

class SupportHelpScreen extends StatelessWidget {
  const SupportHelpScreen({super.key});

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
          'Support & Help',
          style: TextStyle(
            fontSize: wp(context, 5),
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(wp(context, 4)),
        child: Column(
          children: [
            SizedBox(height: hp(context, 2)),
            _buildMenuItem(context, 'FAQs', RoutePath.faqs),
            SizedBox(height: hp(context, 2)),
            _buildMenuItem(context, 'Contact Support', RoutePath.contactSupport),
            SizedBox(height: hp(context, 2)),
            _buildMenuItem(context, 'Report a Problem', RoutePath.reportProblem),
            SizedBox(height: hp(context, 2)),
            _buildMenuItem(context, 'Submit Feedback', RoutePath.submitFeedback),
            SizedBox(height: hp(context, 2)),
            _buildMenuItem(context, 'Community Guidelines', RoutePath.communityGuidelines),
            SizedBox(height: hp(context, 2)),
            _buildMenuItem(context, 'Privacy Policy', RoutePath.privacyPolicy),
            SizedBox(height: hp(context, 2)),
            _buildMenuItem(context, 'Terms & Conditions', RoutePath.termsCondition),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, String routeName) {
    return InkWell(
      onTap: () => context.pushNamed(routeName),
      borderRadius: BorderRadius.circular(wp(context, 3)),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: wp(context, 5),
          vertical: hp(context, 2),
        ),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(wp(context, 3)),
        ),
        child: Row(
          children: [
            Container(
              width: wp(context, 2),
              height: wp(context, 2),
              decoration: const BoxDecoration(
                color: Colors.black87,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: wp(context, 3)),
            Text(
              title,
              style: TextStyle(
                fontSize: wp(context, 4.2),
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
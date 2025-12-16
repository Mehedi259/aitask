// lib/presentation/screens/support_help/community_guidelines.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CommunityGuidelinesScreen extends StatelessWidget {
  const CommunityGuidelinesScreen({super.key});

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
          'Community Guidelines',
          style: TextStyle(
            fontSize: wp(context, 5),
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(wp(context, 5)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Here is a complete, professional, student-friendly, and safe set of Community Guidelines perfectly suited for your AI Student Planner app. These are written in a clear, modern tone and can be used directly in your Settings or Support section.',
              style: TextStyle(
                fontSize: wp(context, 3.8),
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            SizedBox(height: hp(context, 2)),
            Text(
              'You can use this exactly as text content for your UI.',
              style: TextStyle(
                fontSize: wp(context, 3.8),
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            SizedBox(height: hp(context, 2.5)),
            Text(
              'Community Guidelines',
              style: TextStyle(
                fontSize: wp(context, 5),
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: hp(context, 1.5)),
            Text(
              'Our community is built to help students stay organized, productive, and motivated. To keep the environment safe and respectful for everyone, please follow these guidelines.',
              style: TextStyle(
                fontSize: wp(context, 3.8),
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            SizedBox(height: hp(context, 2.5)),
            _buildGuideline(
              context,
              '1. Be Respectful',
              'Treat everyone with kindness. Discrimination, harassment, or rude behavior is not allowed.',
            ),
            _buildGuideline(
              context,
              '2. Keep Your Information Safe',
              'Do not share:\n• Passwords\n• Personal phone numbers\n• Sensitive academic data\n• Financial information\n• Your safety matters.',
            ),
            _buildGuideline(
              context,
              '3. No Harmful Behavior',
              'Do not post or promote anything that encourages:\n• Violence\n• Self-harm\n• Dangerous behavior\n• Harmful challenges or instructions\nWe want all users to feel safe and supported.',
            ),
            _buildGuideline(
              context,
              '4. Accurate & Honest Information',
              'Share accurate and real information when reporting issues or tasks. Avoid false reports or misleading content.',
            ),
            _buildGuideline(
              context,
              '5. No Misuse of AI',
              'Do not use the AI system to:\n• Cheat on exams or assignments\n• Generate harmful or abusive content\n• Spread misinformation\nAI is here to support your learning, not replace it.',
            ),
            _buildGuideline(
              context,
              '6. Respect Intellectual Property',
              'Do not upload content you do not own (copyrighted PDFs, illegal downloads, etc.). Only upload notes, files, or resources you have rights to use.',
            ),
            _buildGuideline(
              context,
              '7. Keep the Platform Clean',
              'Avoid:\n• Spam messages\n• Repeated fake tasks\n• Irrelevant or inappropriate uploads\nUse the platform for studying and productivity.',
            ),
            _buildGuideline(
              context,
              '8. Report Issues Responsibly',
              'If you find a bug or inappropriate behavior, report it directly through "Report a Problem." Do not abuse the reporting system.',
            ),
            _buildGuideline(
              context,
              '9. Be Supportive',
              'Encourage productivity and positive habits. Every student is here to learn and grow.',
            ),
            _buildGuideline(
              context,
              '10. Follow the Law',
              'Illegal activities or content are strictly prohibited.',
            ),
            SizedBox(height: hp(context, 2)),
          ],
        ),
      ),
    );
  }

  Widget _buildGuideline(BuildContext context, String title, String description) {
    return Padding(
      padding: EdgeInsets.only(bottom: hp(context, 2)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: wp(context, 4.2),
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: hp(context, 0.5)),
          Text(
            description,
            style: TextStyle(
              fontSize: wp(context, 3.8),
              color: Colors.grey[700],
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
// lib/presentation/screens/support_help/privacy_policy.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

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
          'Privacy Policy',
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
              'Below is a complete, clear, and app-ready Privacy Policy outline for your Privacy Policy section. This is written in simple, student-friendly language (not overly legal) but looks professional enough for an app.',
              style: TextStyle(
                fontSize: wp(context, 3.8),
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            SizedBox(height: hp(context, 2)),
            Text(
              'You can use this directly inside your app\'s "Privacy Policy" page.',
              style: TextStyle(
                fontSize: wp(context, 3.8),
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            SizedBox(height: hp(context, 2)),
            Text(
              'Privacy Policy (App Version)',
              style: TextStyle(
                fontSize: wp(context, 5),
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: hp(context, 2.5)),
            _buildSection(
              context,
              '1. Introduction',
              'We value your privacy and are committed to protecting your personal information. This privacy policy explains what data we collect, how we use it, and the choices you have over your information.',
            ),
            _buildSection(
              context,
              '2. Information We Collect',
              'We may collect the following types of information:',
            ),
            _buildSubSection(context, 'a. Account Information',
                '• Name\n• Email or phone number\n• Password (encrypted)'),
            _buildSubSection(context, 'b. Academic & Task Information',
                '• Courses and subjects you add\n• Tasks, assignments, and notes you create\n• Study schedule details'),
            _buildSubSection(context, 'c. Device & Usage Data',
                '• Device model\n• App version\n• General usage analytics\n• Crash reports (if enabled)'),
            _buildSubSection(context, 'd. Optional Data',
                '• Files you upload (notes, PDFs, documents)\n• AI chat interactions (used for AI recommendations)'),
            _buildSection(
              context,
              '3. How We Use Your Information',
              'Your data is used to provide and improve the app experience, including:\n• Creating personalized study plans\n• Sending reminders & notifications\n• Improving app performance & user experience\n• Improving app performance\n• Eliminating AI recommendations\n\nWe do not sell your data to third parties.',
            ),
            _buildSection(
              context,
              '4. How We Protect Your Data',
              '• Passwords are encrypted.\n• Data is stored securely on trusted servers.\n• Access is restricted to authorized personnel only.\n• Regular security checks are performed to protect your information.',
            ),
            _buildSection(
              context,
              '5. Sharing of Information',
              'We do not share your data except:',
            ),
            _buildSubSection(context, 'a. With your permission',
                'For customer support.'),
            _buildSubSection(context, 'b. With service providers',
                'For features like payments or cloud storage.'),
            _buildSubSection(context, 'c. If required by law',
                'If a legal authority requires it.\nWe never share your academic notes, tasks, or study data with any advertiser.'),
            _buildSection(
              context,
              '6. AI Data Usage',
              'When you use AI Taskbot or AI planning:\n• Your prompts are processed to generate responses\n• Data is not used to train AI models\n• Data is used anonymously to improve AI accuracy\n• We do not use your private notes or files to train external AI.',
            ),
            _buildSection(
              context,
              '7. Cookies & Tracking',
              'If the app uses web features, basic cookies may be used to:\n• Remember your login sessions\n• Improve performance\n• Analyze user trends\n\nNo tracking cookies for advertising are used.',
            ),
            _buildSection(
              context,
              '8. Your Rights',
              'You can:\n• Edit your profile information\n• Modify or delete tasks and notes\n• Request account deletion\n• Disable notifications\n• Choose what data to share',
            ),
            _buildSection(
              context,
              '9. Deleting Your Account',
              'When you delete your account:\n• All tasks, notes, files, and schedules are permanently deleted.\n• Some data may be retained for legal or security purposes.',
            ),
            _buildSection(
              context,
              '10. Children\'s Privacy',
              'The app is intended for users above a safe age threshold depending on local regulations. We do not knowingly collect personal data from users below the required legal age.',
            ),
            _buildSection(
              context,
              '11. Updates to This Policy',
              'We may update this policy to improve clarity or reflect new regulations. The latest version will always be available inside the app.',
            ),
            _buildSection(
              context,
              '12. Contact Us',
              'If you have any questions about your privacy:\n\nEmail: privacy@aitaskapp.com\n\nSupport: Contact Support — Privacy Inquiry',
            ),
            SizedBox(height: hp(context, 2)),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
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
          SizedBox(height: hp(context, 1)),
          Text(
            content,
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

  Widget _buildSubSection(BuildContext context, String title, String content) {
    return Padding(
      padding: EdgeInsets.only(left: wp(context, 4), bottom: hp(context, 1.5)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: wp(context, 4),
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          SizedBox(height: hp(context, 0.5)),
          Text(
            content,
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
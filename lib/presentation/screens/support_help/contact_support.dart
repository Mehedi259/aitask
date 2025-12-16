// lib/presentation/screens/support_help/contact_support.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ContactSupportScreen extends StatelessWidget {
  const ContactSupportScreen({super.key});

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
          'Contact Support',
          style: TextStyle(
            fontSize: wp(context, 5),
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(wp(context, 6)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Need Help?',
              style: TextStyle(
                fontSize: wp(context, 6),
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: hp(context, 2)),
            Text(
              'If you have any questions or issues, our support team is here to assist you.',
              style: TextStyle(
                fontSize: wp(context, 4),
                color: Colors.black87,
                height: 1.5,
              ),
            ),
            SizedBox(height: hp(context, 3)),
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: wp(context, 4),
                  color: Colors.black87,
                  height: 1.5,
                ),
                children: const [
                  TextSpan(
                    text: 'Email: ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: 'support@laminar.com'),
                ],
              ),
            ),
            SizedBox(height: hp(context, 1.5)),
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: wp(context, 4),
                  color: Colors.black87,
                  height: 1.5,
                ),
                children: const [
                  TextSpan(
                    text: 'Response Time: ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: 'Within 24 hours'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
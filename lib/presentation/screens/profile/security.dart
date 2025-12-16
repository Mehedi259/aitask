// lib/presentation/screens/settings/security.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routes/route_path.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool _loginActivity = true;
  bool _emailPhoneVerification = true;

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
          'Security',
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

            // Change Password
            GestureDetector(
              onTap: () {
                context.pushNamed(
                    RoutePath.changePassword);
              },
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Change Password',
                      style: TextStyle(
                        fontSize: wp(context, 4.2),
                        color: Colors.black87,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: wp(context, 5),
                      color: Colors.black87,
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: hp(context, 2)),

            // Login Activity
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: wp(context, 5),
                vertical: hp(context, 2),
              ),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(wp(context, 3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Login Activity',
                    style: TextStyle(
                      fontSize: wp(context, 4.2),
                      color: Colors.black87,
                    ),
                  ),
                  Switch(
                    value: _loginActivity,
                    onChanged: (value) {
                      setState(() {
                        _loginActivity = value;
                      });
                    },
                    activeColor: Colors.white,
                    activeTrackColor: const Color(0xFF5BA896),
                  ),
                ],
              ),
            ),

            SizedBox(height: hp(context, 2)),

            // Email & Phone verification
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: wp(context, 5),
                vertical: hp(context, 2),
              ),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(wp(context, 3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Email & Phone verification',
                    style: TextStyle(
                      fontSize: wp(context, 4.2),
                      color: Colors.black87,
                    ),
                  ),
                  Switch(
                    value: _emailPhoneVerification,
                    onChanged: (value) {
                      setState(() {
                        _emailPhoneVerification = value;
                      });
                    },
                    activeColor: Colors.white,
                    activeTrackColor: const Color(0xFF5BA896),
                  ),
                ],
              ),
            ),

            SizedBox(height: hp(context, 2)),

            // Delete Account
            GestureDetector(
              onTap: () {
                _showDeleteAccountDialog(context);
              },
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Delete Account',
                      style: TextStyle(
                        fontSize: wp(context, 4.2),
                        color: Colors.red,
                      ),
                    ),
                    Icon(
                      Icons.delete_outline,
                      size: wp(context, 6),
                      color: Colors.red,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text(
          'Are you sure you want to delete your account? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Handle account deletion
            },
            child: const Text(
              'Delete',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
// lib/presentation/screens/settings/notification.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  bool _deadlineNotifications = true;
  bool _assignmentNotifications = true;
  bool _securityAlerts = false;
  bool _pushNotifications = true;
  bool _emailNotifications = false;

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
          'Notification',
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

            _buildNotificationItem(
              'Receive notifications when deadlines is near',
              _deadlineNotifications,
                  (value) => setState(() => _deadlineNotifications = value),
            ),

            SizedBox(height: hp(context, 2)),

            _buildNotificationItem(
              'Notify me when a I\'ve assaign something',
              _assignmentNotifications,
                  (value) => setState(() => _assignmentNotifications = value),
            ),

            SizedBox(height: hp(context, 2)),

            _buildNotificationItem(
              'Security alerts',
              _securityAlerts,
                  (value) => setState(() => _securityAlerts = value),
            ),

            SizedBox(height: hp(context, 2)),

            _buildNotificationItem(
              'Push notifications',
              _pushNotifications,
                  (value) => setState(() => _pushNotifications = value),
            ),

            SizedBox(height: hp(context, 2)),

            _buildNotificationItem(
              'Email notifications',
              _emailNotifications,
                  (value) => setState(() => _emailNotifications = value),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationItem(String title, bool value, Function(bool) onChanged) {
    return Container(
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
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: wp(context, 4),
                color: Colors.black87,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.white,
            activeTrackColor: const Color(0xFF5BA896),
          ),
        ],
      ),
    );
  }
}
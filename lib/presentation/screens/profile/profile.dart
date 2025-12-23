// lib/presentation/screens/profile/profile.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routes/route_path.dart';
import '../../widgets/custom_navigation/custom_navbar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
          onPressed: () => context.go('/${RoutePath.home}'),
        ),
        title: Text(
          'Profile',
          style: TextStyle(
            fontSize: wp(context, 5),
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: hp(context, 2)),

            // Profile Picture
            CircleAvatar(
              radius: wp(context, 12),
              backgroundColor: Colors.grey[300],
              child: Icon(
                Icons.person,
                size: wp(context, 15),
                color: Colors.grey[600],
              ),
            ),

            SizedBox(height: hp(context, 2)),

            Text(
              'James',
              style: TextStyle(
                fontSize: wp(context, 5.5),
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            SizedBox(height: hp(context, 0.5)),

            Text(
              'james@gmail.com',
              style: TextStyle(
                fontSize: wp(context, 3.5),
                color: Colors.grey[600],
              ),
            ),

            SizedBox(height: hp(context, 4)),

            // Menu Items
            _buildMenuItem(
              context,
              icon: Icons.person_outline,
              title: 'Edit Profile',
              onTap: () => context.pushNamed(RoutePath.editProfile),
            ),

            _buildMenuItem(
              context,
              icon: Icons.receipt_outlined,
              title: 'Subscription',
              onTap: () => context.pushNamed(RoutePath.profileSubscription),
            ),

            _buildMenuItem(
              context,
              icon: Icons.notifications_outlined,
              title: 'Notification',
              onTap: () => context.pushNamed(RoutePath.notification),
            ),

            _buildMenuItem(
              context,
              icon: Icons.language_outlined,
              title: 'Language',
              onTap: () => context.pushNamed(RoutePath.selectLanguage),
            ),

            _buildMenuItem(
              context,
              icon: Icons.security_outlined,
              title: 'Security',
              onTap: () => context.pushNamed(RoutePath.security),
            ),

            _buildMenuItem(
              context,
              icon: Icons.headset_mic_outlined,
              title: 'Support & Help',
              onTap: () => context.pushNamed(RoutePath.supportHelp),
            ),

            _buildMenuItem(
              context,
              icon: Icons.logout_outlined,
              title: 'Logout',
              onTap: () {
                _showLogoutDialog(context);
              },
            ),

            SizedBox(height: hp(context, 12)),
          ],
        ),
      ),
      bottomNavigationBar: const CustomNavBar(currentIndex: 4),
    );
  }

  Widget _buildMenuItem(
      BuildContext context, {
        required IconData icon,
        required String title,
        required VoidCallback onTap,
      }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: wp(context, 5), vertical: hp(context, 1)),
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(wp(context, 4)),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(wp(context, 4)),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(wp(context, 2.5)),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(wp(context, 3)),
                ),
                child: Icon(icon, size: wp(context, 6), color: Colors.black87),
              ),

              SizedBox(width: wp(context, 4)),

              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: wp(context, 4),
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),

              Icon(
                Icons.arrow_forward_ios,
                size: wp(context, 4.5),
                color: Colors.grey[600],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(wp(context, 5)),
        ),
        title: Text(
          'Logout',
          style: TextStyle(
            fontSize: wp(context, 5),
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          'Are you sure you want to logout?',
          style: TextStyle(fontSize: wp(context, 4)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(
                fontSize: wp(context, 4),
                color: Colors.grey[600],
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.go('/${RoutePath.login}');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(wp(context, 3)),
              ),
            ),
            child: Text(
              'Logout',
              style: TextStyle(fontSize: wp(context, 4)),
            ),
          ),
        ],
      ),
    );
  }
}
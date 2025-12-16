// lib/presentation/screens/settings/edit_profile.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _nameController = TextEditingController(text: 'James');
  final TextEditingController _emailController = TextEditingController(text: 'james@gmail.com');
  String _selectedGender = 'Male';
  String _dateOfBirth = '12/11/2001';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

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
          'Edit Profile',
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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: hp(context, 2)),

            // Profile Picture
            Stack(
              children: [
                Container(
                  width: wp(context, 30),
                  height: wp(context, 30),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: NetworkImage('https://via.placeholder.com/150'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.all(wp(context, 2)),
                    decoration: const BoxDecoration(
                      color: Color(0xFF5BA896),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                      size: wp(context, 5),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: hp(context, 2)),

            Text(
              'James',
              style: TextStyle(
                fontSize: wp(context, 5),
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            Text(
              'james@gmail.com',
              style: TextStyle(
                fontSize: wp(context, 4),
                color: Colors.grey[600],
              ),
            ),

            SizedBox(height: hp(context, 4)),

            // Personal Information
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Personal Information',
                style: TextStyle(
                  fontSize: wp(context, 4.5),
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),

            SizedBox(height: hp(context, 3)),

            // Full Name
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Full Name',
                style: TextStyle(
                  fontSize: wp(context, 4),
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: hp(context, 1)),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(wp(context, 3)),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.all(wp(context, 4)),
              ),
            ),

            SizedBox(height: hp(context, 2.5)),

            // Email Address
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Email Address',
                style: TextStyle(
                  fontSize: wp(context, 4),
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: hp(context, 1)),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(wp(context, 3)),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.all(wp(context, 4)),
              ),
            ),

            SizedBox(height: hp(context, 2.5)),

            // Date of Birth
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Date of Birth',
                style: TextStyle(
                  fontSize: wp(context, 4),
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: hp(context, 1)),
            Container(
              padding: EdgeInsets.all(wp(context, 4)),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(wp(context, 3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, color: Colors.grey[600], size: wp(context, 5)),
                  SizedBox(width: wp(context, 3)),
                  Text(
                    _dateOfBirth,
                    style: TextStyle(
                      fontSize: wp(context, 4),
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: hp(context, 2.5)),

            // Gender
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Gender',
                style: TextStyle(
                  fontSize: wp(context, 4),
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            SizedBox(height: hp(context, 1)),
            Container(
              padding: EdgeInsets.symmetric(horizontal: wp(context, 4)),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(wp(context, 3)),
              ),
              child: DropdownButton<String>(
                value: _selectedGender,
                isExpanded: true,
                underline: const SizedBox(),
                items: ['Male', 'Female', 'Other']
                    .map((gender) => DropdownMenuItem(
                  value: gender,
                  child: Text(gender),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedGender = value!;
                  });
                },
              ),
            ),

            SizedBox(height: hp(context, 5)),

            // Save Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Profile updated successfully!'),
                      backgroundColor: Color(0xFF5BA896),
                    ),
                  );
                  context.pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black87,
                  padding: EdgeInsets.symmetric(vertical: hp(context, 2)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(wp(context, 3)),
                  ),
                ),
                child: Text(
                  'Save',
                  style: TextStyle(
                    fontSize: wp(context, 4.5),
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
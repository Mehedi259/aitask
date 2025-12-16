// lib/presentation/screens/settings/select_language.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SelectLanguageScreen extends StatefulWidget {
  const SelectLanguageScreen({super.key});

  @override
  State<SelectLanguageScreen> createState() => _SelectLanguageScreenState();
}

class _SelectLanguageScreenState extends State<SelectLanguageScreen> {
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
          'Language',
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

            GestureDetector(
              onTap: () {
                // Navigate to language selection page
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
                      'Select Language',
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
          ],
        ),
      ),
    );
  }
}
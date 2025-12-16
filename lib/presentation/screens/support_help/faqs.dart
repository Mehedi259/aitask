// lib/presentation/screens/support_help/faqs.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FaqsScreen extends StatefulWidget {
  const FaqsScreen({super.key});

  @override
  State<FaqsScreen> createState() => _FaqsScreenState();
}

class _FaqsScreenState extends State<FaqsScreen> {
  final Map<String, bool> _expandedSections = {
    'Task & Assignments': false,
    'AI Planning System': false,
    'Calendar & Study Session': false,
    'Notifications & Reminders': false,
  };

  final Map<String, List<String>> _faqQuestions = {
    'Task & Assignments': [
      'How do I create a new task or assignment?',
    ],
    'AI Planning System': [
      'How does the AI plan my study schedule?',
      'Can I edit the AI-generated schedule?',
    ],
    'Calendar & Study Session': [],
    'Notifications & Reminders': [],
  };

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
          'FAQs',
          style: TextStyle(
            fontSize: wp(context, 5),
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(wp(context, 5)),
        children: _expandedSections.keys.map((section) {
          return _buildFaqSection(context, section);
        }).toList(),
      ),
    );
  }

  Widget _buildFaqSection(BuildContext context, String title) {
    final isExpanded = _expandedSections[title] ?? false;
    final questions = _faqQuestions[title] ?? [];

    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              _expandedSections[title] = !isExpanded;
            });
          },
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: wp(context, 4),
              vertical: hp(context, 2),
            ),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey[300]!,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: wp(context, 4.5),
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Icon(
                  isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  color: Colors.black87,
                  size: wp(context, 6),
                ),
              ],
            ),
          ),
        ),
        if (isExpanded && questions.isNotEmpty)
          ...questions.map((question) => Container(
            padding: EdgeInsets.symmetric(
              horizontal: wp(context, 6),
              vertical: hp(context, 2),
            ),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey[200]!,
                  width: 1,
                ),
              ),
            ),
            child: Text(
              question,
              style: TextStyle(
                fontSize: wp(context, 4),
                color: Colors.black87,
              ),
            ),
          )),
        SizedBox(height: hp(context, 2)),
      ],
    );
  }
}
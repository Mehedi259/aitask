// lib/presentation/screens/support_help/submit_feedback.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SubmitFeedbackScreen extends StatefulWidget {
  const SubmitFeedbackScreen({super.key});

  @override
  State<SubmitFeedbackScreen> createState() => _SubmitFeedbackScreenState();
}

class _SubmitFeedbackScreenState extends State<SubmitFeedbackScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _agreedToTerms = false;
  String _selectedCountry = 'United States';
  String _selectedLanguage = 'English (US)';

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
          'Submit Feedback',
          style: TextStyle(
            fontSize: wp(context, 5),
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(wp(context, 5)),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildLabel(context, 'First name'),
              SizedBox(height: hp(context, 1)),
              _buildTextField(context, 'Your name'),
              SizedBox(height: hp(context, 2.5)),
              _buildLabel(context, 'Last name'),
              SizedBox(height: hp(context, 1)),
              _buildTextField(context, 'name@example.com'),
              SizedBox(height: hp(context, 2.5)),
              _buildLabel(context, 'Email'),
              SizedBox(height: hp(context, 1)),
              _buildTextField(context, '+1(646) 786-5060'),
              SizedBox(height: hp(context, 2.5)),
              _buildLabel(context, 'Phone number'),
              SizedBox(height: hp(context, 1)),
              _buildTextField(context, '+(12) 345 6789'),
              SizedBox(height: hp(context, 2.5)),
              _buildLabel(context, 'Country', showInfo: true),
              SizedBox(height: hp(context, 1)),
              _buildDropdown(
                context,
                _selectedCountry,
                ['United States', 'United Kingdom', 'Canada'],
                    (value) => setState(() => _selectedCountry = value!),
              ),
              SizedBox(height: hp(context, 2.5)),
              _buildLabel(context, 'Select language', showInfo: true),
              SizedBox(height: hp(context, 1)),
              _buildDropdown(
                context,
                _selectedLanguage,
                ['English (US)', 'English (UK)', 'Spanish'],
                    (value) => setState(() => _selectedLanguage = value!),
              ),
              SizedBox(height: hp(context, 2.5)),
              _buildLabel(context, 'Your message'),
              SizedBox(height: hp(context, 1)),
              _buildMessageField(context),
              SizedBox(height: hp(context, 2.5)),
              _buildAgreementCheckbox(context),
              SizedBox(height: hp(context, 3)),
              _buildSubmitButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(BuildContext context, String text, {bool showInfo = false}) {
    return Row(
      children: [
        Text(
          text,
          style: TextStyle(
            fontSize: wp(context, 4),
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        if (showInfo) ...[
          SizedBox(width: wp(context, 1)),
          Icon(
            Icons.info_outline,
            size: wp(context, 4),
            color: Colors.grey,
          ),
        ],
      ],
    );
  }

  Widget _buildTextField(BuildContext context, String hint) {
    return TextFormField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          color: Colors.grey[400],
          fontSize: wp(context, 4),
        ),
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(wp(context, 3)),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: wp(context, 4),
          vertical: hp(context, 2),
        ),
      ),
    );
  }

  Widget _buildDropdown(
      BuildContext context,
      String value,
      List<String> items,
      ValueChanged<String?> onChanged,
      ) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: wp(context, 4)),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(wp(context, 3)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
          items: items.map((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: TextStyle(
                  fontSize: wp(context, 4),
                  color: Colors.grey[600],
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildMessageField(BuildContext context) {
    return TextFormField(
      maxLines: 6,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(wp(context, 3)),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: wp(context, 4),
          vertical: hp(context, 2),
        ),
      ),
    );
  }

  Widget _buildAgreementCheckbox(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: wp(context, 5),
          height: wp(context, 5),
          child: Checkbox(
            value: _agreedToTerms,
            onChanged: (value) => setState(() => _agreedToTerms = value!),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(wp(context, 1)),
            ),
          ),
        ),
        SizedBox(width: wp(context, 2)),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(
                fontSize: wp(context, 3.5),
                color: Colors.grey[700],
                height: 1.4,
              ),
              children: const [
                TextSpan(
                  text: 'By submitting this form, you confirm that you have read and agree to ',
                ),
                TextSpan(
                  text: "Laminar's Terms of Service",
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextSpan(text: ' and '),
                TextSpan(
                  text: 'Privacy Statement',
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _agreedToTerms
            ? () {
          if (_formKey.currentState!.validate()) {
            // Submit form
          }
        }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2962FF),
          disabledBackgroundColor: Colors.grey[300],
          padding: EdgeInsets.symmetric(vertical: hp(context, 2)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(wp(context, 3)),
          ),
          elevation: 0,
        ),
        child: Text(
          'Submit feedback',
          style: TextStyle(
            fontSize: wp(context, 4),
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
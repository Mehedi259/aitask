// lib/presentation/screens/support_help/terms_condition.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TermsConditionScreen extends StatelessWidget {
  const TermsConditionScreen({super.key});

  double wp(BuildContext context, double percent) =>
      MediaQuery.of(context).size.width * percent / 100;

  double hp(BuildContext context, double percent) =>
      MediaQuery.of(context).size.height * percent / 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.black87),
              onPressed: () => context.pop(),
            ),
            title: Text(
              'Terms & Condition',
              style: TextStyle(
                fontSize: wp(context, 5),
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(wp(context, 5)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () => context.pop(),
                      icon: const Icon(Icons.arrow_back, size: 18),
                      label: const Text('Get started'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2962FF),
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(
                          horizontal: wp(context, 8),
                          vertical: hp(context, 1.5),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(wp(context, 2)),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),
                  SizedBox(height: hp(context, 3)),
                  Text(
                    'Welcome to Laminar',
                    style: TextStyle(
                      fontSize: wp(context, 6),
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: hp(context, 2)),
                  Text(
                    'These Terms of Use constitute a legally binding agreement made between you, whether personally or on behalf of an entity ("you") and Crafty Dwarf LLC ("Company", "we", "us", or "our"), concerning your access to and use of the https://themesberg.com website as well as any other media form, media channel, mobile website or mobile application related, linked, or otherwise connected thereto (collectively, the "Site"). The Site provides an online marketplace for the following goods, products, and/or services: website themes and templates (the "Marketplace Offerings"). In order to help make the Site a secure environment for the purchase and sale of Marketplace Offerings, all users are required to accept and comply with these Terms of Use.',
                    style: TextStyle(
                      fontSize: wp(context, 3.8),
                      color: Colors.grey[600],
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: hp(context, 2)),
                  Text(
                    'Supplemental terms and conditions or documents that may be posted on the Site from time to time are hereby expressly incorporated herein by reference. We reserve the right, in our sole discretion, to make changes or modifications to these Terms of Use at any time and for any reason.',
                    style: TextStyle(
                      fontSize: wp(context, 3.8),
                      color: Colors.grey[600],
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: hp(context, 2)),
                  Text(
                    'The information provided on the Site is not intended for distribution to or use by any person or entity in any jurisdiction or country where such distribution or use would be contrary to law or regulation or which would subject us to any registration requirement within such jurisdiction or country. Accordingly, those persons who choose to access the Site from other locations do so on their own initiative and are solely responsible for compliance with local laws, if and to the extent local laws are applicable.',
                    style: TextStyle(
                      fontSize: wp(context, 3.8),
                      color: Colors.grey[600],
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: hp(context, 2)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
// lib/core/routes/routes.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/screens/authentication/create_account.dart';
import '../../presentation/screens/authentication/create_account_otp.dart';
import '../../presentation/screens/authentication/forget_password.dart';
import '../../presentation/screens/authentication/forget_password_otp.dart';
import '../../presentation/screens/authentication/login.dart';
import '../../presentation/screens/authentication/reset_password.dart';
import '../../presentation/screens/authentication/reset_password_success.dart';
import '../../presentation/screens/calender/calender.dart';
import '../../presentation/screens/home/home.dart';
import '../../presentation/screens/profile/change_password.dart';
import '../../presentation/screens/profile/edit.dart';
import '../../presentation/screens/profile/notification.dart';
import '../../presentation/screens/profile/profile.dart';
import '../../presentation/screens/profile/security.dart';
import '../../presentation/screens/profile/select_language.dart';
import '../../presentation/screens/profile/subscription.dart';
import '../../presentation/screens/splash/splash.dart';
import '../../presentation/screens/subscription/subscription.dart';
import '../../presentation/screens/support_help/support_help.dart';
import '../../presentation/screens/support_help/faqs.dart';
import '../../presentation/screens/support_help/contact_support.dart';
import '../../presentation/screens/support_help/report_problem.dart';
import '../../presentation/screens/support_help/submit_feedback.dart';
import '../../presentation/screens/support_help/community_guidelines.dart';
import '../../presentation/screens/support_help/privacy_policy.dart';
import '../../presentation/screens/support_help/terms_condition.dart';
import '../../presentation/screens/task/add_task.dart';
import '../../presentation/screens/task/task.dart';
import '../../presentation/screens/task_bot/task_bot.dart';
import 'route_observer.dart';
import 'route_path.dart';

class AppRouter {
  static final GoRouter initRoute = GoRouter(
    initialLocation: RoutePath.splash.addBasePath,
    debugLogDiagnostics: true,
    routes: [
      /// Splash
      GoRoute(
        name: RoutePath.splash,
        path: RoutePath.splash.addBasePath,
        builder: (context, state) => const SplashScreen(),
      ),

      /// Authentication
      GoRoute(
        name: RoutePath.login,
        path: RoutePath.login.addBasePath,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        name: RoutePath.createAccount,
        path: RoutePath.createAccount.addBasePath,
        builder: (context, state) => const CreateAccountScreen(),
      ),
      GoRoute(
        name: RoutePath.createAccountOtp,
        path: RoutePath.createAccountOtp.addBasePath,
        builder: (context, state) => const CreateAccountOtpScreen(),
      ),
      GoRoute(
        name: RoutePath.forgetPassword,
        path: RoutePath.forgetPassword.addBasePath,
        builder: (context, state) => const ForgetPasswordScreen(),
      ),
      GoRoute(
        name: RoutePath.forgetPasswordOtp,
        path: RoutePath.forgetPasswordOtp.addBasePath,
        builder: (context, state) => const ForgetPasswordOtpScreen(),
      ),
      GoRoute(
        name: RoutePath.resetPassword,
        path: RoutePath.resetPassword.addBasePath,
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        name: RoutePath.resetPasswordSuccess,
        path: RoutePath.resetPasswordSuccess.addBasePath,
        builder: (context, state) => const ResetPasswordSuccessScreen(),
      ),

      /// Subscription
      GoRoute(
        name: RoutePath.subscription,
        path: RoutePath.subscription.addBasePath,
        builder: (context, state) => const SubscriptionScreen(),
      ),

      /// Home
      GoRoute(
        name: RoutePath.home,
        path: RoutePath.home.addBasePath,
        builder: (context, state) => const HomeScreen(),
      ),

      /// Task
      GoRoute(
        name: RoutePath.task,
        path: RoutePath.task.addBasePath,
        builder: (context, state) => const TaskScreen(),
      ),
      GoRoute(
        name: RoutePath.addTask,
        path: RoutePath.addTask.addBasePath,
        builder: (context, state) => const AddTaskScreen(),
      ),

      /// Task Bot
      GoRoute(
        name: RoutePath.taskBot,
        path: RoutePath.taskBot.addBasePath,
        builder: (context, state) => const TaskBotScreen(),
      ),

      /// Calendar
      GoRoute(
        name: RoutePath.calendar,
        path: RoutePath.calendar.addBasePath,
        builder: (context, state) => const CalendarScreen(),
      ),

      /// Profile
      GoRoute(
        name: RoutePath.profile,
        path: RoutePath.profile.addBasePath,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        name: RoutePath.editProfile,
        path: RoutePath.editProfile.addBasePath,
        builder: (context, state) => const EditProfileScreen(),
      ),
      GoRoute(
        name: RoutePath.profileSubscription,
        path: RoutePath.profileSubscription.addBasePath,
        builder: (context, state) => const SubscriptionScreenProfile(),
      ),
      GoRoute(
        name: RoutePath.notification,
        path: RoutePath.notification.addBasePath,
        builder: (context, state) => const NotificationScreen(),
      ),
      GoRoute(
        name: RoutePath.selectLanguage,
        path: RoutePath.selectLanguage.addBasePath,
        builder: (context, state) => const SelectLanguageScreen(),
      ),
      GoRoute(
        name: RoutePath.security,
        path: RoutePath.security.addBasePath,
        builder: (context, state) => const SecurityScreen(),
      ),
      GoRoute(
        name: RoutePath.changePassword,
        path: RoutePath.changePassword.addBasePath,
        builder: (context, state) => const ChangePasswordScreen(),
      ),

      /// Support & Help
      GoRoute(
        name: RoutePath.supportHelp,
        path: RoutePath.supportHelp.addBasePath,
        builder: (context, state) => const SupportHelpScreen(),
      ),
      GoRoute(
        name: RoutePath.faqs,
        path: RoutePath.faqs.addBasePath,
        builder: (context, state) => const FaqsScreen(),
      ),
      GoRoute(
        name: RoutePath.contactSupport,
        path: RoutePath.contactSupport.addBasePath,
        builder: (context, state) => const ContactSupportScreen(),
      ),
      GoRoute(
        name: RoutePath.reportProblem,
        path: RoutePath.reportProblem.addBasePath,
        builder: (context, state) => const ReportProblemScreen(),
      ),
      GoRoute(
        name: RoutePath.submitFeedback,
        path: RoutePath.submitFeedback.addBasePath,
        builder: (context, state) => const SubmitFeedbackScreen(),
      ),
      GoRoute(
        name: RoutePath.communityGuidelines,
        path: RoutePath.communityGuidelines.addBasePath,
        builder: (context, state) => const CommunityGuidelinesScreen(),
      ),
      GoRoute(
        name: RoutePath.privacyPolicy,
        path: RoutePath.privacyPolicy.addBasePath,
        builder: (context, state) => const PrivacyPolicyScreen(),
      ),
      GoRoute(
        name: RoutePath.termsCondition,
        path: RoutePath.termsCondition.addBasePath,
        builder: (context, state) => const TermsConditionScreen(),
      ),

      /// Notification
      GoRoute(
        name: RoutePath.notificationList,
        path: RoutePath.notificationList.addBasePath,
        builder: (context, state) => const NotificationScreen(),
      ),
    ],
    observers: [routeObserver],
  );

  static GoRouter get route => initRoute;
}

// Extension for base path
extension BasePathExtension on String {
  String get addBasePath => '/$this';
}
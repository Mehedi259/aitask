// lib/presentation/widgets/custom_navigation/custom_navbar.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routes/route_path.dart';

class CustomNavBar extends StatelessWidget {
  final int currentIndex;

  const CustomNavBar({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: width * 0.05,
        vertical: width * 0.04,
      ),
      height: 66,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment(0.5, -0.1),
          end: Alignment(0.5, 1.2),
          colors: [
            Color(0xFF272829),
            Color(0xFF75787B),
          ],
        ),
        borderRadius: BorderRadius.circular(48),
        border: Border.all(color: const Color(0x33323232)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x28000000),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(
            context,
            index: 0,
            inactiveIcon: 'assets/icons/homeInActive.png',
            activeIcon: 'assets/icons/homeActive.png',
            label: 'Home',
            route: RoutePath.home,
          ),
          _navItem(
            context,
            index: 1,
            inactiveIcon: 'assets/icons/taskInactive.png',
            activeIcon: 'assets/icons/taskActive.png',
            label: 'Task',
            route: RoutePath.task,
          ),
          _navItem(
            context,
            index: 2,
            inactiveIcon: 'assets/icons/taskbotInActive.png',
            activeIcon: 'assets/icons/taskbotActive.png',
            label: 'Taskbot',
            route: RoutePath.taskBot,
          ),
          _navItem(
            context,
            index: 3,
            inactiveIcon: 'assets/icons/calenderInActive.png',
            activeIcon: 'assets/icons/calenderActive.png',
            label: 'Calender',
            route: RoutePath.calendar,
          ),
          _navItem(
            context,
            index: 4,
            inactiveIcon: 'assets/icons/profileInActive.png',
            activeIcon: 'assets/icons/profileActive.png',
            label: 'Profile',
            route: RoutePath.profile,
          ),
        ],
      ),
    );
  }

  Widget _navItem(
      BuildContext context, {
        required int index,
        required String inactiveIcon,
        required String activeIcon,
        required String label,
        required String route,
      }) {
    final isActive = currentIndex == index;

    return GestureDetector(
      onTap: () {
        if (!isActive) context.goNamed(route);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: isActive ? 84 : 24,
        height: isActive ? 50 : 24,
        padding: isActive
            ? const EdgeInsets.symmetric(vertical: 5)
            : EdgeInsets.zero,
        decoration: isActive
            ? BoxDecoration(
          color: const Color(0xFF323232),
          borderRadius: BorderRadius.circular(29),
          boxShadow: const [
            BoxShadow(
              color: Color(0x28000000),
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        )
            : null,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              isActive ? activeIcon : inactiveIcon,
              width: 24,
              height: 24,
              fit: BoxFit.contain,
            ),
            if (isActive) ...[
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF4CB588),
                  fontSize: 10,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.05,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

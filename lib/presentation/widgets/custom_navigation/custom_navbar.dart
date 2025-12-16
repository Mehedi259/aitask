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
    final horizontalMargin = width * 0.05; // ~20 logical pixels for typical phones
    final bottomMargin = width * 0.05;
    final verticalPadding = width * 0.03;

    return Container(
      margin: EdgeInsets.only(
        left: horizontalMargin,
        right: horizontalMargin,
        bottom: bottomMargin,
      ),
      padding: EdgeInsets.symmetric(vertical: verticalPadding, horizontal: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF2C3E50),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(context, icon: Icons.home_outlined, selectedIcon: Icons.home, label: 'Home', index: 0, route: RoutePath.home),
          _buildNavItem(context, icon: Icons.list_alt_outlined, selectedIcon: Icons.list_alt, label: 'Task', index: 1, route: RoutePath.task),
          _buildNavItem(context, icon: Icons.smart_toy_outlined, selectedIcon: Icons.smart_toy, label: 'Taskbot', index: 2, route: RoutePath.taskBot),
          _buildNavItem(context, icon: Icons.calendar_today_outlined, selectedIcon: Icons.calendar_today, label: 'Calender', index: 3, route: RoutePath.calendar),
          _buildNavItem(context, icon: Icons.person_outline, selectedIcon: Icons.person, label: 'Profile', index: 4, route: RoutePath.profile),
        ],
      ),
    );
  }

  Widget _buildNavItem(
      BuildContext context, {
        required IconData icon,
        required IconData selectedIcon,
        required String label,
        required int index,
        required String route,
      }) {
    bool isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () {
        if (!isSelected) {
          context.goNamed(route);
        }
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 16 : 12,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF5BA896) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? selectedIcon : icon,
              size: 24,
              color: isSelected ? Colors.white : Colors.grey[400],
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

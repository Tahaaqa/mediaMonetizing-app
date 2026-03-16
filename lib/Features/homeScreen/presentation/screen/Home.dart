import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/utils/colors/appColors.dart';
import '../../../../core/utils/theme/app_theme.dart';
import '../../../Funds/presentation/screen/FundsScreen.dart';
import '../../../LinksPreview/presentation/screen/LinksScreen.dart';
import '../../../Settings/presentation/screen/settingsScreen.dart';
import '../../../createLink/presentation/screen/createLInk.dart';

class NavItem {
  final IconData icon;
  final String label;

  const NavItem({required this.icon, required this.label});
}

const List<NavItem> navItems = [
  NavItem(icon: Icons.add_link_rounded, label: 'Create'),
  NavItem(icon: Icons.account_balance_wallet_rounded, label: 'Funds'),
  NavItem(icon: Icons.link_rounded, label: 'Links'),
  NavItem(icon: Icons.settings, label: 'Settings'),
];

class homePage extends StatefulWidget {
  const homePage({super.key});

  @override
  State<homePage> createState() => _homePageState();
}

class _homePageState extends State<homePage> {
  int currentIndex = 0;

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      CreateLinkPage(),
      FundsScreen(),
      LinksScreen(),
      SettingScreen(),
    ];
  }

  void _onItemTapped(int index) {
    if (index == currentIndex) return;
    HapticFeedback.lightImpact();
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: IndexedStack(index: currentIndex, children: _screens),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
        decoration: BoxDecoration(
          color: AppColors.card,
          border: Border.all(color: AppColors.border, width: 2),
          borderRadius: BorderRadius.circular(AppRadius.card),
          boxShadow: AppShadows.hardBlack(offset: 4),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: SizedBox(
            height: 72,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(navItems.length, (index) {
                return _buildNavItem(index);
              }),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index) {
    final isSelected = currentIndex == index;
    final item = navItems[index];

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: isSelected
              ? AppColors.primary.withOpacity(0.15)
              : AppColors.transparent,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              scale: isSelected ? 1.15 : 1.0,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutBack,
              child: Icon(
                item.icon,
                size: 26,
                color: isSelected ? AppColors.foreground : AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontSize: isSelected ? 11 : 10,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected ? AppColors.foreground : AppColors.textMuted,
                letterSpacing: 0.3,
              ),
              child: Text(item.label),
            ),
            if (isSelected)
              Container(
                margin: const EdgeInsets.only(top: 3),
                width: 16,
                height: 3,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              )
            else
              const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}

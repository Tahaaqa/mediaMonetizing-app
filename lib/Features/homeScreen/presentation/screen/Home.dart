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
          boxShadow: AppShadows.card,
        ),
        child: SizedBox(
          height: 80,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(navItems.length, (index) {
              return _buildNavItem(index);
            }),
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.button),
          color: isSelected ? AppColors.primary : AppColors.transparent,
          border: isSelected
              ? Border.all(color: AppColors.border, width: 2)
              : null,
          boxShadow: isSelected ? AppShadows.hardBlack(offset: 3) : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              item.icon,
              size: 24,
              color: isSelected ? AppColors.textOnPrimary : AppColors.textMuted,
            ),
            const SizedBox(height: 4),
            Text(
              item.label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color:
                    isSelected ? AppColors.textOnPrimary : AppColors.textMuted,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

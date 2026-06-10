import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../view_model/home_view_model.dart';

class HomeBottomNav extends StatelessWidget {
  const HomeBottomNav({required this.viewModel, super.key});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.surfaceHigh)),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadowSoft,
            blurRadius: 12,
            offset: Offset(0, -3),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 14),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            for (var i = 0; i < viewModel.navItems.length; i++)
              Expanded(
                child: HomeNavButton(
                  item: viewModel.navItems[i],
                  selected: viewModel.selectedIndex == i,
                  onTap: () => viewModel.selectTab(i),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class HomeNavButton extends StatelessWidget {
  const HomeNavButton({
    required this.item,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final HomeNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 7),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.secondaryContainer
                : AppColors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                selected ? item.activeIcon : item.icon,
                color: selected ? AppColors.white : AppColors.onSurfaceVariant,
                size: 24,
              ),
              const SizedBox(height: 3),
              FittedBox(
                child: Text(
                  item.label,
                  style: TextStyle(
                    color: selected
                        ? AppColors.white
                        : AppColors.onSurfaceVariant,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

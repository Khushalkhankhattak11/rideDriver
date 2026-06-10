import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../shared/link_riders_ui.dart';
import 'registration_style.dart';

class TimelineCard extends StatelessWidget {
  const TimelineCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: cardDecoration(),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LabelCaps('REGISTRATION TIMELINE', color: AppColors.outline),
          SizedBox(height: 22),
          TimelineItem(
            done: true,
            title: 'Documents Uploaded',
            subtitle: 'Completed today',
          ),
          TimelineItem(
            active: true,
            title: 'Verification in Progress',
            subtitle: 'Our agents are checking your documents',
          ),
          TimelineItem(
            title: 'Registration Active',
            subtitle: 'Pending approval',
          ),
        ],
      ),
    );
  }
}

class TimelineItem extends StatelessWidget {
  const TimelineItem({
    required this.title,
    required this.subtitle,
    this.done = false,
    this.active = false,
    super.key,
  });

  final String title;
  final String subtitle;
  final bool done;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final color = done || active
        ? AppColors.secondary
        : AppColors.outlineVariant;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: done ? AppColors.secondary : AppColors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: color, width: 2),
            ),
            child: done
                ? const Icon(
                    Icons.check_rounded,
                    color: AppColors.white,
                    size: 16,
                  )
                : active
                ? Center(
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: done || active
                        ? AppColors.primary
                        : AppColors.outline,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: done || active
                        ? AppColors.onSurfaceVariant
                        : AppColors.outline,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/constants/app_colors.dart';
import '../../view_model/driver_registration_view_model.dart';
import '../widgets/registration_widgets.dart';

class RegistrationSubmittedScreen extends StatelessWidget {
  const RegistrationSubmittedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DriverRegistrationViewModel>();

    if (viewModel.isApproved) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.home, (route) => false);
      });
    }

    return RegistrationShell(
      title: 'Vehicle Registration',
      child: Column(
        children: [
          const SizedBox(height: 36),
          Container(
            width: 128,
            height: 128,
            decoration: const BoxDecoration(
              color: AppColors.secondaryContainer,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.verified_rounded,
              color: AppColors.white,
              size: 76,
            ),
          ),
          const SizedBox(height: 32),
          Text(
            viewModel.isApproved
                ? 'Application Approved!'
                : 'Application Submitted!',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 12),
          CenterText(
            viewModel.isApproved
                ? 'Your driver account is active. Redirecting to dashboard...'
                : 'Our team is reviewing your vehicle details. You will stay here until an admin approves your driver account.',
          ),
          const SizedBox(height: 36),
          const TimelineCard(),
          const SizedBox(height: 28),
          if (viewModel.isApproved)
            PrimaryActionButton(
              label: 'Back to Dashboard',
              icon: Icons.dashboard_outlined,
              onPressed: () => Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(AppRoutes.home, (route) => false),
            )
          else
            PrimaryActionButton(
              label: 'Refresh Approval Status',
              icon: Icons.refresh_rounded,
              onPressed: () => context
                  .read<DriverRegistrationViewModel>()
                  .refreshApprovalStatus(),
            ),
          const SizedBox(height: 24),
          RichText(
            text: const TextSpan(
              style: TextStyle(color: AppColors.onSurfaceVariant, fontSize: 14),
              children: [
                TextSpan(text: 'Need help? '),
                TextSpan(
                  text: 'Contact Support',
                  style: TextStyle(
                    color: AppColors.secondary,
                    fontWeight: FontWeight.w700,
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

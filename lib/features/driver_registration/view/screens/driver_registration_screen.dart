import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../view_model/driver_registration_view_model.dart';
import '../widgets/registration_widgets.dart';

class DriverRegistrationScreen extends StatelessWidget {
  const DriverRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DriverRegistrationViewModel>();

    return RegistrationShell(
      showAppBar: false,
      showBottomNav: false,
      child: Column(
        children: [
          const StepProgress(
            label: 'Step 1 of 3',
            percentLabel: '33% Complete',
            value: 1 / 3,
          ),
          const PhotoUploadCard(),
          const AppTextField(
            label: 'Full Name',
            hint: 'Enter your full legal name',
          ),
          const SizedBox(height: 16),
          const AppTextField(
            label: 'Email Address',
            hint: 'example@email.com',
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          const PhoneField(),
          const SizedBox(height: 16),
          AppDropdownField(
            label: 'Current City',
            hint: 'Select your city',
            value: viewModel.selectedCity,
            items: viewModel.cities,
            onChanged: viewModel.updateCity,
          ),
          const SizedBox(height: 24),
          const InfoCard(
            icon: Icons.verified_user_outlined,
            title: 'Identity Verification',
            message:
                'Your data is securely encrypted. We only use this information for account verification and security purposes.',
          ),
          const SizedBox(height: 24),
          PrimaryActionButton(
            label: 'Next: Vehicle',
            icon: Icons.arrow_forward_rounded,
            onPressed: () {
              if (viewModel.profilePhotoUrl == null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile photo is required.')),
                );
                return;
              }
              Navigator.of(context).pushNamed(AppRoutes.vehicleRegistration);
            },
          ),
        ],
      ),
    );
  }
}

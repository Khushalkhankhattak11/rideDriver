import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../view_model/driver_registration_view_model.dart';
import '../widgets/registration_widgets.dart';

class DocumentUploadScreen extends StatelessWidget {
  const DocumentUploadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DriverRegistrationViewModel>();

    return RegistrationShell(
      title: 'Vehicle Registration',
      showBottomNav: true,
      bottomNavIndex: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const StepProgress(
            label: 'Step 3 of 3: Driver Registration',
            percentLabel: '100% Complete',
            value: 1,
          ),
          const HeaderCopy(
            title: 'Upload Documents',
            message:
                'Ensure all documents are clearly visible and valid. Scanned copies or high-quality photos are accepted.',
          ),
          const DocumentUploadCard(
            icon: Icons.upload_file_rounded,
            title: 'Vehicle Registration (Excise)',
            message:
                'Upload the front and back of your excise registration book or card.',
            action: 'UPLOAD',
            uploadType: RegistrationUploadType.vehicleRegistration,
          ),
          const SizedBox(height: 14),
          const DocumentUploadCard(
            icon: Icons.verified_user_outlined,
            title: 'Car Insurance Policy',
            message: 'Valid insurance document covering the vehicle.',
            action: 'ADD POLICY',
          ),
          const SizedBox(height: 14),
          const DocumentUploadCard(
            icon: Icons.photo_camera_outlined,
            title: 'Vehicle Photos',
            message: 'Clear shots from the front and driver-side.',
            action: 'TAKE PHOTOS',
            uploadType: RegistrationUploadType.vehiclePhoto,
          ),
          const SizedBox(height: 24),
          const InfoCard(
            icon: Icons.info_outline_rounded,
            title: 'Verification Timeline',
            message:
                'Once submitted, our compliance team will manually review your documents. This process typically takes 24 to 48 hours.',
            pale: true,
          ),
          const SizedBox(height: 24),
          if (viewModel.canEditApplication) ...[
            PrimaryActionButton(
              label: viewModel.isSubmitted
                  ? 'Update Submitted Application'
                  : 'Submit for Review',
              onPressed: () async {
                try {
                  await context
                      .read<DriverRegistrationViewModel>()
                      .submitForReview();
                  if (!context.mounted) return;
                  Navigator.of(
                    context,
                  ).pushNamed(AppRoutes.registrationSubmitted);
                } on StateError catch (error) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(error.message)));
                }
              },
            ),
            TextButton(
              onPressed: () async {
                await context.read<DriverRegistrationViewModel>().saveDraft();
                if (!context.mounted) return;
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Draft saved.')));
              },
              child: const CenterText('SAVE AS DRAFT'),
            ),
          ] else
            PrimaryActionButton(
              label: 'Continue to Dashboard',
              icon: Icons.dashboard_outlined,
              onPressed: () => Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(AppRoutes.home, (route) => false),
            ),
        ],
      ),
    );
  }
}

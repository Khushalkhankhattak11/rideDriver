import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../view_model/driver_registration_view_model.dart';
import '../widgets/registration_widgets.dart';

class VehicleRegistrationScreen extends StatelessWidget {
  const VehicleRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DriverRegistrationViewModel>();

    return RegistrationShell(
      title: 'Vehicle Registration',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const StepProgress(
            label: 'Step 2 of 3',
            percentLabel: '66% Complete',
            value: 2 / 3,
          ),
          const HeaderCopy(
            title: 'Basic Information',
            message:
                "Tell us about the vehicle you'll be driving. This helps passengers identify you at the pickup point.",
          ),
          const VehiclePreview(),
          const SizedBox(height: 16),
          const AppTextField(label: 'Vehicle Make', hint: 'e.g. Toyota'),
          const SizedBox(height: 16),
          const AppTextField(label: 'Vehicle Model', hint: 'e.g. Corolla'),
          const SizedBox(height: 16),
          AppDropdownField(
            label: 'Manufacturing Year',
            hint: 'Select Year',
            value: viewModel.selectedYear,
            items: viewModel.manufacturingYears,
            onChanged: viewModel.updateYear,
          ),
          const SizedBox(height: 16),
          const AppTextField(
            label: 'Vehicle Color',
            hint: 'e.g. Metallic Silver',
          ),
          const SizedBox(height: 16),
          const AppTextField(
            label: 'License Plate Number',
            hint: 'ABC-1234',
            prefixIcon: Icons.pin_outlined,
          ),
          const SizedBox(height: 24),
          PrimaryActionButton(
            label: 'Next: Documents',
            icon: Icons.arrow_forward_rounded,
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.documentUpload),
          ),
          const SizedBox(height: 12),
          const CenterText(
            'By continuing, you confirm that these details are accurate as per your vehicle registration documents.',
          ),
        ],
      ),
    );
  }
}

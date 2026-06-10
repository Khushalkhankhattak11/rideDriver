import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../view_model/post_ride_view_model.dart';
import '../widgets/post_ride_widgets.dart';

class PostRideVehicleScreen extends StatelessWidget {
  const PostRideVehicleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PostRideViewModel>();

    return PostRideShell(
      leadingIcon: Icons.arrow_back_rounded,
      onLeadingPressed: () => Navigator.of(context).maybePop(),
      footer: PostRideFooterButton(
        label: 'Publish Ride',
        icon: Icons.rocket_launch_outlined,
        onPressed: () => Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.manageRide, (route) => false),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const StepHeader(),
          const SizedBox(height: 24),
          const ScreenHeader(
            title: 'Select your vehicle',
            message: "Choose the car you'll be driving for this journey.",
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < viewModel.vehicles.length; i++) ...[
            VehicleOptionCard(
              vehicle: viewModel.vehicles[i],
              selected: viewModel.selectedVehicleIndex == i,
              onTap: () => viewModel.selectVehicle(i),
            ),
            const SizedBox(height: 16),
          ],
          FareCard(summary: viewModel.fareSummary),
          const SizedBox(height: 24),
          SeatsStepper(viewModel: viewModel),
          const SizedBox(height: 24),
          JourneyPreviewCard(route: viewModel.journeyPreview),
        ],
      ),
    );
  }
}

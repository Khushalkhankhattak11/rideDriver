import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../view_model/post_ride_view_model.dart';
import '../widgets/post_ride_widgets.dart';

class PostRideDetailsScreen extends StatelessWidget {
  const PostRideDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PostRideViewModel>();

    return PostRideShell(
      leadingIcon: Icons.close_rounded,
      stepLabel: 'Step 1 of 2',
      onLeadingPressed: () => Navigator.of(context).maybePop(),
      footer: PostRideFooterButton(
        label: 'Next Step',
        icon: Icons.arrow_forward_rounded,
        onPressed: () =>
            Navigator.of(context).pushNamed(AppRoutes.postRideVehicle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ScreenHeader(
            title: 'Offer a Ride',
            message:
                'Fill in your journey details to find passengers heading your way.',
          ),
          const ProgressBar(value: 0.5),
          const SizedBox(height: 24),
          JourneyDetailsCard(routes: viewModel.popularRoutes),
          const SizedBox(height: 24),
          const MapHintCard(),
        ],
      ),
    );
  }
}

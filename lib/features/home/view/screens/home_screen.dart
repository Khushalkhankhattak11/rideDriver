import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../post_ride/view/post_ride_screens.dart';
import '../../view_model/home_view_model.dart';
import '../widgets/home_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static void openPostRide(BuildContext context) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).push(MaterialPageRoute(builder: (_) => const PostRideDetailsScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewModel>(
      builder: (context, viewModel, child) {
        return Scaffold(
          backgroundColor: AppColors.surface,
          appBar: const DashboardAppBar(),
          body: IndexedStack(
            index: viewModel.selectedIndex,
            children: const [
              DashboardTab(),
              SimpleHomeTab(
                icon: Icons.directions_car_filled_rounded,
                title: 'My Rides',
                message:
                    'Your posted rides and passenger bookings will appear here.',
              ),
              EarningsTab(),
              SimpleHomeTab(
                icon: Icons.person_rounded,
                title: 'Profile',
                message: 'Manage driver details, documents, and preferences.',
              ),
            ],
          ),
          floatingActionButton: viewModel.selectedIndex == 0
              ? FloatingActionButton.extended(
                  key: const ValueKey('post_ride_fab'),
                  onPressed: () => openPostRide(context),
                  backgroundColor: AppColors.secondary,
                  foregroundColor: AppColors.white,
                  icon: const Icon(Icons.add_circle_outline_rounded),
                  label: const Text('Post a New Ride'),
                )
              : null,
          bottomNavigationBar: HomeBottomNav(viewModel: viewModel),
        );
      },
    );
  }
}

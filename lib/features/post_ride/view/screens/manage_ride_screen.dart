import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../view_model/post_ride_view_model.dart';
import '../widgets/post_ride_widgets.dart';

class ManageRideScreen extends StatefulWidget {
  const ManageRideScreen({super.key});

  @override
  State<ManageRideScreen> createState() => _ManageRideScreenState();
}

class _ManageRideScreenState extends State<ManageRideScreen> {
  var _startingJourney = false;

  Future<void> _startJourney() async {
    if (_startingJourney) return;

    setState(() => _startingJourney = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));

    if (!mounted) return;
    setState(() => _startingJourney = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Journey started. Opening navigation...')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PostRideViewModel>();

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.primary,
        elevation: 0,
        scrolledUnderElevation: 0,
        shape: const Border(bottom: BorderSide(color: AppColors.surfaceHigh)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        titleSpacing: 0,
        title: Text(
          'Manage Ride',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: const [
          IconButton(
            onPressed: null,
            icon: Icon(Icons.share_rounded, color: AppColors.onSurfaceVariant),
          ),
          Padding(padding: EdgeInsets.only(right: 16), child: DriverAvatar()),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
                    children: [
                      ManageTripHeaderCard(details: viewModel.manageRide),
                      const SizedBox(height: 24),
                      PassengerSection(
                        passengers: viewModel.passengers,
                        seatsFilledLabel: viewModel.manageRide.seatsFilledLabel,
                      ),
                      const SizedBox(height: 24),
                      const ManageRideMapPreview(),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  border: Border(top: BorderSide(color: AppColors.surfaceHigh)),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: FilledButton.icon(
                        onPressed: _startingJourney ? null : _startJourney,
                        icon: _startingJourney
                            ? const SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                  color: AppColors.white,
                                ),
                              )
                            : const Icon(Icons.play_circle_fill_rounded),
                        label: Text(
                          _startingJourney ? 'Starting...' : 'Start Journey',
                        ),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.secondary,
                          disabledBackgroundColor: AppColors.onSurfaceVariant,
                          foregroundColor: AppColors.white,
                          disabledForegroundColor: AppColors.white,
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../shared/link_riders_ui.dart';
import '../../view_model/post_ride_view_model.dart';

import 'post_ride_shell_widgets.dart';

class StepHeader extends StatelessWidget {
  const StepHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            LabelCaps('Step 2 of 2', color: AppColors.primary),
            LabelCaps('Vehicle & Pricing'),
          ],
        ),
        SizedBox(height: 8),
        ProgressBar(value: 1),
      ],
    );
  }
}

class VehicleOptionCard extends StatelessWidget {
  const VehicleOptionCard({
    required this.vehicle,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final RideVehicleOption vehicle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surfaceLowest,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected
                ? AppColors.secondaryContainer
                : AppColors.surfaceHigh,
            width: selected ? 2 : 1,
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadowLight,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.directions_car_rounded,
                color: selected
                    ? AppColors.secondary
                    : AppColors.onSurfaceVariant,
                size: 34,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Opacity(
                opacity: selected ? 1 : 0.72,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      vehicle.name,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      vehicle.details,
                      style: const TextStyle(
                        color: AppColors.onSurfaceVariant,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.secondaryFixed
                            : AppColors.surfaceHigh,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: LabelCaps(
                        vehicle.tier,
                        color: selected
                            ? AppColors.selectedTierText
                            : AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (selected)
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.secondaryContainer,
              ),
          ],
        ),
      ),
    );
  }
}

class FareCard extends StatelessWidget {
  const FareCard({required this.summary, super.key});

  final FareSummary summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  summary.label,
                  style: const TextStyle(color: AppColors.onSurfaceVariant),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: LabelCaps(summary.badge, color: AppColors.white),
              ),
            ],
          ),
          const SizedBox(height: 8),
          RichText(
            text: TextSpan(
              style: DefaultTextStyle.of(context).style,
              children: [
                TextSpan(
                  text: summary.amount,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextSpan(
                  text: summary.suffix,
                  style: const TextStyle(color: AppColors.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            summary.note,
            style: const TextStyle(
              color: AppColors.onSurfaceVariant,
              fontSize: 14,
              fontStyle: FontStyle.italic,
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class SeatsStepper extends StatelessWidget {
  const SeatsStepper({required this.viewModel, super.key});

  final PostRideViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const LabelCaps('Number of Available Seats'),
        const SizedBox(height: 8),
        Container(
          width: 192,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.surfaceLowest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.surfaceHigh),
          ),
          child: Row(
            children: [
              StepperButton(
                icon: Icons.remove_rounded,
                onPressed: viewModel.decrementSeats,
              ),
              Expanded(
                child: Text(
                  '${viewModel.availableSeats}',
                  textAlign: TextAlign.center,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              StepperButton(
                icon: Icons.add_rounded,
                onPressed: viewModel.incrementSeats,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class StepperButton extends StatelessWidget {
  const StepperButton({required this.icon, required this.onPressed, super.key});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: onPressed,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        backgroundColor: AppColors.surfaceContainer,
        foregroundColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }
}

class JourneyPreviewCard extends StatelessWidget {
  const JourneyPreviewCard({required this.route, super.key});

  final RideRouteDetails route;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.surfaceHigh),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            width: 4,
            height: 112,
            child: ColoredBox(color: AppColors.secondary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const LabelCaps('Journey Preview'),
                const SizedBox(height: 14),
                PreviewRouteCopy(route: route),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PreviewRouteCopy extends StatelessWidget {
  const PreviewRouteCopy({required this.route, super.key});

  final RideRouteDetails route;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Column(
          children: [
            RouteSmallDot(outlined: true),
            SizedBox(height: 8),
            SizedBox(
              width: 2,
              height: 32,
              child: ColoredBox(color: AppColors.outlineVariant),
            ),
            SizedBox(height: 8),
            RouteSmallDot(),
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                route.originCity,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              Text(
                route.originPlace,
                style: const TextStyle(
                  color: AppColors.onSurfaceVariant,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                route.destinationCity,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              Text(
                route.destinationPlace,
                style: const TextStyle(
                  color: AppColors.onSurfaceVariant,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class RouteSmallDot extends StatelessWidget {
  const RouteSmallDot({this.outlined = false, super.key});

  final bool outlined;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 11,
      height: 11,
      decoration: BoxDecoration(
        color: outlined ? AppColors.surface : AppColors.secondary,
        shape: BoxShape.circle,
        border: outlined
            ? Border.all(color: AppColors.secondary, width: 2)
            : null,
      ),
    );
  }
}

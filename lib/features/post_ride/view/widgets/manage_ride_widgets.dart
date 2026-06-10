import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../shared/link_riders_ui.dart';
import '../../view_model/post_ride_view_model.dart';
import 'post_ride_style.dart';

class DriverAvatar extends StatelessWidget {
  const DriverAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.secondaryFixed,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.secondaryContainer, width: 2),
      ),
      alignment: Alignment.center,
      child: const Text(
        'DR',
        style: TextStyle(
          color: AppColors.secondary,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class ManageTripHeaderCard extends StatelessWidget {
  const ManageTripHeaderCard({required this.details, super.key});

  final ManageRideDetails details;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: cardDecoration().copyWith(
        border: Border.all(color: AppColors.surfaceHigh),
      ),
      child: Stack(
        children: [
          const Positioned.fill(
            left: 0,
            right: null,
            child: SizedBox(
              width: 4,
              child: ColoredBox(color: AppColors.secondary),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.secondaryFixed,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: LabelCaps(
                              details.status,
                              color: AppColors.secondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            details.title,
                            style: Theme.of(context).textTheme.headlineSmall
                                ?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          details.time,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          details.date,
                          style: const TextStyle(
                            color: AppColors.onSurfaceVariant,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ManageRouteSummary(route: details.route),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ManageRouteSummary extends StatelessWidget {
  const ManageRouteSummary({required this.route, super.key});

  final RideRouteDetails route;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surfaceLow,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Column(
            children: [
              Icon(
                Icons.trip_origin_rounded,
                color: AppColors.secondary,
                size: 20,
              ),
              SizedBox(
                width: 2,
                height: 28,
                child: ColoredBox(color: AppColors.outlineVariant),
              ),
              Icon(Icons.location_on_rounded, color: AppColors.error, size: 20),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  route.originPlace,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  route.destinationPlace,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 16,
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

class PassengerSection extends StatelessWidget {
  const PassengerSection({
    required this.passengers,
    required this.seatsFilledLabel,
    super.key,
  });

  final List<RidePassenger> passengers;
  final String seatsFilledLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                'Confirmed Passengers',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            LabelCaps(seatsFilledLabel),
          ],
        ),
        const SizedBox(height: 16),
        for (final passenger in passengers) ...[
          PassengerCard(passenger: passenger),
          const SizedBox(height: 16),
        ],
      ],
    );
  }
}

class PassengerCard extends StatelessWidget {
  const PassengerCard({required this.passenger, super.key});

  final RidePassenger passenger;

  void _showAction(BuildContext context, String action) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$action ${passenger.name}')));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration().copyWith(
        border: Border.all(color: AppColors.surfaceHigh),
      ),
      child: Row(
        children: [
          PassengerAvatar(passenger: passenger),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  passenger.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      color: AppColors.outline,
                      size: 15,
                    ),
                    const SizedBox(width: 3),
                    Flexible(
                      child: Text(
                        '${passenger.rating} - ${passenger.rides}',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.onSurfaceVariant,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Row(
            children: [
              PassengerActionButton(
                icon: Icons.call_rounded,
                tooltip: 'Call ${passenger.name}',
                onPressed: () => _showAction(context, 'Calling'),
              ),
              const SizedBox(width: 8),
              PassengerActionButton(
                icon: Icons.chat_bubble_rounded,
                tooltip: 'Message ${passenger.name}',
                onPressed: () => _showAction(context, 'Messaging'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PassengerAvatar extends StatelessWidget {
  const PassengerAvatar({required this.passenger, super.key});

  final RidePassenger passenger;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 58,
      height: 58,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: passenger.color,
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(
              passenger.initials,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: AppColors.white, width: 2),
              ),
              child: Text(
                passenger.seat,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PassengerActionButton extends StatelessWidget {
  const PassengerActionButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    super.key,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: IconButton.filledTonal(
        onPressed: onPressed,
        icon: Icon(icon, size: 20),
        style: IconButton.styleFrom(
          backgroundColor: AppColors.surfaceContainer,
          foregroundColor: AppColors.secondary,
          shape: const CircleBorder(),
          fixedSize: const Size.square(40),
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }
}

class ManageRideMapPreview extends StatelessWidget {
  const ManageRideMapPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.surfaceHigh),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: ManageRideMapPainter())),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.24),
              ),
            ),
          ),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.82),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: AppColors.white.withValues(alpha: 0.55),
                ),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.map_rounded, color: AppColors.secondary, size: 20),
                  SizedBox(width: 8),
                  LabelCaps('View Full Route', color: AppColors.primary),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ManageRideMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = AppColors.white.withValues(alpha: 0.72)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final minorRoadPaint = Paint()
      ..color = AppColors.outlineVariant.withValues(alpha: 0.38)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final routePaint = Paint()
      ..color = AppColors.secondaryContainer
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 6; i++) {
      final y = size.height * (0.08 + i * 0.18);
      canvas.drawLine(
        Offset(-12, y),
        Offset(size.width + 12, y + 18),
        gridPaint,
      );
    }

    for (var i = 0; i < 5; i++) {
      final x = size.width * (0.08 + i * 0.22);
      canvas.drawLine(
        Offset(x, -8),
        Offset(x + 26, size.height + 8),
        minorRoadPaint,
      );
    }

    final route = Path()
      ..moveTo(size.width * 0.12, size.height * 0.72)
      ..cubicTo(
        size.width * 0.30,
        size.height * 0.42,
        size.width * 0.46,
        size.height * 0.84,
        size.width * 0.63,
        size.height * 0.48,
      )
      ..cubicTo(
        size.width * 0.72,
        size.height * 0.28,
        size.width * 0.82,
        size.height * 0.30,
        size.width * 0.90,
        size.height * 0.22,
      );

    canvas.drawPath(route, routePaint);
    _drawPin(canvas, Offset(size.width * 0.12, size.height * 0.72), false);
    _drawPin(canvas, Offset(size.width * 0.90, size.height * 0.22), true);
  }

  void _drawPin(Canvas canvas, Offset center, bool filled) {
    final fillPaint = Paint()
      ..color = filled ? AppColors.secondaryContainer : AppColors.surfaceLowest
      ..style = PaintingStyle.fill;
    final strokePaint = Paint()
      ..color = AppColors.secondaryContainer
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawCircle(center, 8, fillPaint);
    canvas.drawCircle(center, 8, strokePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

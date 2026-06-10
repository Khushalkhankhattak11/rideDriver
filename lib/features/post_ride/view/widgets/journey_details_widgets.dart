import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../shared/link_riders_ui.dart';
import '../../view_model/post_ride_view_model.dart';
import 'post_ride_style.dart';

class JourneyDetailsCard extends StatefulWidget {
  const JourneyDetailsCard({required this.routes, super.key});

  final List<PopularRoute> routes;

  @override
  State<JourneyDetailsCard> createState() => _JourneyDetailsCardState();
}

class _JourneyDetailsCardState extends State<JourneyDetailsCard> {
  final _departureController = TextEditingController();
  final _arrivalController = TextEditingController();

  DateTime? _departureDate;
  TimeOfDay? _departureTime;

  @override
  void dispose() {
    _departureController.dispose();
    _arrivalController.dispose();
    super.dispose();
  }

  void _selectRoute(String departure, String arrival) {
    _departureController.text = departure;
    _arrivalController.text = arrival;
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final selected = await showDatePicker(
      context: context,
      initialDate: _departureDate ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: DateTime(now.year + 2),
    );

    if (selected == null) return;
    setState(() => _departureDate = selected);
  }

  Future<void> _pickTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: _departureTime ?? TimeOfDay.now(),
    );

    if (selected == null) return;
    setState(() => _departureTime = selected);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);
    final dateText = _departureDate == null
        ? null
        : localizations.formatMediumDate(_departureDate!);
    final timeText = _departureTime == null
        ? null
        : localizations.formatTimeOfDay(_departureTime!);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RouteInputGroup(
            departureController: _departureController,
            arrivalController: _arrivalController,
          ),
          const SizedBox(height: 24),
          DateTimeRow(
            dateText: dateText,
            timeText: timeText,
            onDateTap: _pickDate,
            onTimeTap: _pickTime,
          ),
          const SizedBox(height: 24),
          const LabelCaps('Popular Routes', color: AppColors.outline),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final route in widget.routes)
                RouteChip(
                  route.label,
                  onPressed: () => _selectRoute(route.departure, route.arrival),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class RouteInputGroup extends StatelessWidget {
  const RouteInputGroup({
    required this.departureController,
    required this.arrivalController,
    super.key,
  });

  final TextEditingController departureController;
  final TextEditingController arrivalController;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned(
          left: 7,
          top: 28,
          bottom: 28,
          child: DottedRouteLine(),
        ),
        Column(
          children: [
            RouteTextField(
              label: 'Departure City',
              hint: 'e.g. Lahore',
              filledDestination: false,
              controller: departureController,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 24),
            RouteTextField(
              label: 'Arrival City',
              hint: 'e.g. Islamabad',
              filledDestination: true,
              controller: arrivalController,
              textInputAction: TextInputAction.done,
            ),
          ],
        ),
      ],
    );
  }
}

class RouteTextField extends StatelessWidget {
  const RouteTextField({
    required this.label,
    required this.hint,
    required this.filledDestination,
    required this.controller,
    required this.textInputAction,
    super.key,
  });

  final String label;
  final String hint;
  final bool filledDestination;
  final TextEditingController controller;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 32),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: -32,
            top: 13,
            child: filledDestination
                ? Container(
                    width: 16,
                    height: 16,
                    color: AppColors.secondaryContainer,
                    alignment: Alignment.center,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceLowest,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.secondaryContainer,
                        width: 2,
                      ),
                    ),
                  ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LabelCaps(label),
              TextField(
                controller: controller,
                textInputAction: textInputAction,
                textCapitalization: TextCapitalization.words,
                decoration: underlineDecoration(hint),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DottedRouteLine extends StatelessWidget {
  const DottedRouteLine({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < 9; i++)
          Container(
            width: 2,
            height: 4,
            margin: const EdgeInsets.only(bottom: 4),
            color: AppColors.dottedRoute,
          ),
      ],
    );
  }
}

class DateTimeRow extends StatelessWidget {
  const DateTimeRow({
    required this.dateText,
    required this.timeText,
    required this.onDateTap,
    required this.onTimeTap,
    super.key,
  });

  final String? dateText;
  final String? timeText;
  final VoidCallback onDateTap;
  final VoidCallback onTimeTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppUnderlineField(
            label: 'Date',
            hint: 'Select date',
            value: dateText,
            icon: Icons.calendar_today_outlined,
            onTap: onDateTap,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: AppUnderlineField(
            label: 'Time',
            hint: 'Select time',
            value: timeText,
            icon: Icons.schedule_rounded,
            onTap: onTimeTap,
          ),
        ),
      ],
    );
  }
}

class AppUnderlineField extends StatelessWidget {
  const AppUnderlineField({
    required this.label,
    required this.hint,
    required this.value,
    required this.icon,
    required this.onTap,
    super.key,
  });

  final String label;
  final String hint;
  final String? value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LabelCaps(label),
        InkWell(
          onTap: onTap,
          child: InputDecorator(
            decoration: underlineDecoration(hint).copyWith(
              suffixIcon: Icon(icon, color: AppColors.outline, size: 20),
            ),
            child: Text(
              value ?? hint,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: value == null ? AppColors.outline : AppColors.primary,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class RouteChip extends StatelessWidget {
  const RouteChip(this.label, {required this.onPressed, super.key});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      label: Text(label),
      onPressed: onPressed,
      backgroundColor: AppColors.surfaceContainer,
      side: BorderSide.none,
      labelStyle: const TextStyle(color: AppColors.onSurfaceVariant),
    );
  }
}

class MapHintCard extends StatelessWidget {
  const MapHintCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 132,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.surfaceHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: MapHintPainter())),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.transparent,
                    AppColors.surface.withValues(alpha: 0.86),
                  ],
                ),
              ),
            ),
          ),
          const Positioned(
            left: 16,
            right: 16,
            bottom: 14,
            child: Row(
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  color: AppColors.secondary,
                  size: 18,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Routes are calculated for the fastest travel time.',
                    style: TextStyle(
                      color: AppColors.onSurfaceVariant,
                      fontSize: 14,
                    ),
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

class MapHintPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final roadPaint = Paint()
      ..color = AppColors.white.withValues(alpha: 0.85)
      ..strokeWidth = 5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final routePaint = Paint()
      ..color = AppColors.secondaryContainer
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 5; i++) {
      final y = size.height * (0.18 + i * 0.16);
      canvas.drawLine(Offset(0, y), Offset(size.width, y + 24), roadPaint);
    }

    final path = Path()
      ..moveTo(size.width * 0.12, size.height * 0.72)
      ..cubicTo(
        size.width * 0.28,
        size.height * 0.24,
        size.width * 0.58,
        size.height * 0.86,
        size.width * 0.86,
        size.height * 0.34,
      );
    canvas.drawPath(path, routePaint);
    canvas.drawCircle(
      Offset(size.width * 0.12, size.height * 0.72),
      7,
      Paint()..color = AppColors.surfaceLowest,
    );
    canvas.drawCircle(
      Offset(size.width * 0.12, size.height * 0.72),
      7,
      Paint()
        ..color = AppColors.secondaryContainer
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
    canvas.drawCircle(
      Offset(size.width * 0.86, size.height * 0.34),
      7,
      Paint()..color = AppColors.secondaryContainer,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

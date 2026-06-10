import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/link_riders_ui.dart';
import '../../../post_ride/view/post_ride_screens.dart';
import '../../view_model/home_view_model.dart';
import 'home_style.dart';

class DashboardAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DashboardAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.surface,
      foregroundColor: AppColors.primary,
      elevation: 0,
      scrolledUnderElevation: 0,
      shape: const Border(bottom: BorderSide(color: AppColors.surfaceHigh)),
      leading: IconButton(
        icon: const Icon(Icons.menu_rounded),
        onPressed: () {},
      ),
      titleSpacing: 0,
      title: Text(
        AppConstants.appTitle,
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w800,
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.surfaceHigh,
            child: Icon(Icons.person_rounded, color: AppColors.secondary),
          ),
        ),
      ],
    );
  }
}

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 112),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LabelCaps(viewModel.dashboardDateLabel),
                const SizedBox(height: 8),
                EarningsCard(viewModel: viewModel),
                const SizedBox(height: 16),
                const PostRideCtaCard(),
                const SizedBox(height: 24),
                StatsGrid(stats: viewModel.dashboardStats),
                const SizedBox(height: 24),
                ActiveRidesSection(ride: viewModel.activeRide),
                const SizedBox(height: 24),
                InsightGrid(insights: viewModel.dashboardInsights),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class EarningsCard extends StatelessWidget {
  const EarningsCard({required this.viewModel, super.key});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: cardDecoration(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                viewModel.todayEarningsLabel,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                viewModel.todayEarningsAmount,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.secondaryContainer.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(999),
            ),
            child: LabelCaps(
              viewModel.earningsChangeLabel,
              color: AppColors.secondary,
            ),
          ),
        ],
      ),
    );
  }
}

class PostRideCtaCard extends StatelessWidget {
  const PostRideCtaCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        key: const ValueKey('post_ride_dashboard_button'),
        onPressed: () => Navigator.of(context, rootNavigator: true).push(
          MaterialPageRoute(builder: (_) => const PostRideDetailsScreen()),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.secondary,
          foregroundColor: AppColors.white,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: const Icon(Icons.add_circle_outline_rounded),
        label: const Text(
          'Post a New Ride',
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
    );
  }
}

class StatsGrid extends StatelessWidget {
  const StatsGrid({required this.stats, super.key});

  final List<DashboardStat> stats;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: stats.length,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.22,
      ),
      itemBuilder: (context, index) {
        final stat = stats[index];
        return Container(
          decoration: cardDecoration(),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(stat.icon, color: AppColors.secondary, size: 28),
              const SizedBox(height: 6),
              Text(
                stat.value,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              LabelCaps(stat.label, color: AppColors.outline),
            ],
          ),
        );
      },
    );
  }
}

class ActiveRidesSection extends StatelessWidget {
  const ActiveRidesSection({required this.ride, super.key});

  final ActiveRideSummary ride;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Active Rides',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
            TextButton(onPressed: () {}, child: const Text('VIEW ALL')),
          ],
        ),
        const SizedBox(height: 8),
        ActiveRideCard(ride: ride),
      ],
    );
  }
}

class ActiveRideCard extends StatelessWidget {
  const ActiveRideCard({required this.ride, super.key});

  final ActiveRideSummary ride;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: cardDecoration().copyWith(
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadowCard,
            blurRadius: 14,
            offset: Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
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
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const RouteMarker(),
                    const SizedBox(width: 16),
                    Expanded(child: RouteCopy(ride: ride)),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.errorContainer,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.person_rounded,
                                  color: AppColors.onErrorContainer,
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    '${ride.bookedSeats}/${ride.totalSeats} Seats Booked',
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: AppColors.onErrorContainer,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            ride.estimatedTotal,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const LabelCaps(
                            'Est. Total',
                            color: AppColors.outline,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 32, color: AppColors.surfaceContainer),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.calendar_today_rounded,
                          color: AppColors.secondary,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(ride.departureText),
                      ],
                    ),
                    FilledButton(
                      onPressed: () =>
                          Navigator.of(context).pushNamed(AppRoutes.manageRide),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.secondary,
                        foregroundColor: AppColors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text('MANAGE RIDE'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RouteMarker extends StatelessWidget {
  const RouteMarker({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        routeDot(AppColors.secondary),
        Container(
          width: 2,
          height: 64,
          margin: const EdgeInsets.symmetric(vertical: 4),
          color: AppColors.routeDivider,
        ),
        routeDot(AppColors.primary),
      ],
    );
  }

  Widget routeDot(Color color) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 2),
      ),
    );
  }
}

class RouteCopy extends StatelessWidget {
  const RouteCopy({required this.ride, super.key});

  final ActiveRideSummary ride;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const LabelCaps('Origin', color: AppColors.outline),
        Text(
          ride.origin.city,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        Text(
          ride.origin.place,
          style: const TextStyle(
            color: AppColors.onSurfaceVariant,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 24),
        const LabelCaps('Destination', color: AppColors.outline),
        Text(
          ride.destination.city,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        Text(
          ride.destination.place,
          style: const TextStyle(
            color: AppColors.onSurfaceVariant,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

class InsightGrid extends StatelessWidget {
  const InsightGrid({required this.insights, super.key});

  final List<DashboardInsight> insights;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final narrow = constraints.maxWidth < 620;
        final children = insights
            .map((insight) => InsightCard(insight: insight))
            .toList();

        if (children.isEmpty) {
          return const SizedBox.shrink();
        }

        if (narrow) {
          return Column(
            children: [
              for (var i = 0; i < children.length; i++) ...[
                if (i > 0) const SizedBox(height: 16),
                children[i],
              ],
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < children.length; i++) ...[
              if (i > 0) const SizedBox(width: 16),
              Expanded(child: children[i]),
            ],
          ],
        );
      },
    );
  }
}

class InsightCard extends StatelessWidget {
  const InsightCard({required this.insight, super.key});

  final DashboardInsight insight;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: insight.dark ? AppColors.insightDark : AppColors.surfaceHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: insight.dark
                  ? AppColors.secondaryContainer.withValues(alpha: 0.20)
                  : AppColors.white.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              insight.icon,
              color: insight.dark ? AppColors.white : AppColors.primary,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  insight.title,
                  style: TextStyle(
                    color: insight.dark ? AppColors.white : AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  insight.message,
                  style: TextStyle(
                    color: insight.dark
                        ? AppColors.white.withValues(alpha: 0.80)
                        : AppColors.onSurfaceVariant,
                    height: 1.35,
                    fontSize: 14,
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

class SimpleHomeTab extends StatelessWidget {
  const SimpleHomeTab({
    required this.icon,
    required this.title,
    required this.message,
    super.key,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.secondary, size: 72),
            const SizedBox(height: 18),
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

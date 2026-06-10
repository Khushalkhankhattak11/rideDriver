import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../shared/link_riders_ui.dart';
import '../../view_model/home_view_model.dart';
import 'home_style.dart';

class EarningsTab extends StatelessWidget {
  const EarningsTab({super.key});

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
                EarningsBalanceSection(viewModel: viewModel),
                const SizedBox(height: 24),
                WeeklySummaryCard(
                  range: viewModel.weeklySummaryRange,
                  bars: viewModel.weeklyEarnings,
                ),
                const SizedBox(height: 24),
                PastEarningsSection(earnings: viewModel.pastEarnings),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class EarningsBalanceSection extends StatelessWidget {
  const EarningsBalanceSection({required this.viewModel, super.key});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final narrow = constraints.maxWidth < 720;
        final balanceCard = CurrentBalanceCard(
          balance: viewModel.currentBalance,
        );
        final stats = EarningsMiniStats(stats: viewModel.earningsMiniStats);

        if (narrow) {
          return Column(
            children: [balanceCard, const SizedBox(height: 16), stats],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 2, child: balanceCard),
            const SizedBox(width: 16),
            Expanded(child: stats),
          ],
        );
      },
    );
  }
}

class CurrentBalanceCard extends StatelessWidget {
  const CurrentBalanceCard({required this.balance, super.key});

  final String balance;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: cardDecoration().copyWith(
        border: Border.all(color: AppColors.surfaceHigh),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LabelCaps('Current Balance'),
          const SizedBox(height: 4),
          Text(
            balance,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 28),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton(
                onPressed: () {},
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Withdraw Earnings'),
              ),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  backgroundColor: AppColors.surfaceLow,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 14,
                  ),
                  side: const BorderSide(color: AppColors.surfaceHigh),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('View Statements'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class EarningsMiniStats extends StatelessWidget {
  const EarningsMiniStats({required this.stats, super.key});

  final List<EarningsMiniStat> stats;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < stats.length; i++) ...[
          if (i > 0) const SizedBox(height: 16),
          EarningsMiniStatCard(stat: stats[i]),
        ],
      ],
    );
  }
}

class EarningsMiniStatCard extends StatelessWidget {
  const EarningsMiniStatCard({required this.stat, super.key});

  final EarningsMiniStat stat;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: cardDecoration().copyWith(
        border: Border.all(color: AppColors.surfaceHigh),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: stat.background,
              shape: BoxShape.circle,
            ),
            child: Icon(stat.icon, color: stat.iconColor),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LabelCaps(stat.title),
              const SizedBox(height: 3),
              Text(
                stat.value,
                style: const TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class WeeklySummaryCard extends StatelessWidget {
  const WeeklySummaryCard({required this.range, required this.bars, super.key});

  final String range;
  final List<WeeklyEarningBar> bars;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: cardDecoration().copyWith(
        border: Border.all(color: AppColors.surfaceHigh),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Weekly Summary',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    range,
                    style: const TextStyle(
                      color: AppColors.onSurfaceVariant,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceLow,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: const [
                    PeriodPill(label: 'Week', selected: true),
                    PeriodPill(label: 'Month'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          SizedBox(
            height: 256,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < bars.length; i++)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: EarningsBar(
                        day: bars[i].day,
                        value: bars[i].value,
                        label: bars[i].label,
                        highlighted: bars[i].highlighted,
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

class PeriodPill extends StatelessWidget {
  const PeriodPill({required this.label, this.selected = false, super.key});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: selected ? AppColors.white : AppColors.transparent,
        borderRadius: BorderRadius.circular(6),
        boxShadow: selected
            ? const [BoxShadow(color: AppColors.shadowSoft, blurRadius: 6)]
            : null,
      ),
      child: LabelCaps(
        label,
        color: selected ? AppColors.primary : AppColors.onSurfaceVariant,
      ),
    );
  }
}

class EarningsBar extends StatelessWidget {
  const EarningsBar({
    required this.day,
    required this.value,
    required this.label,
    this.highlighted = false,
    super.key,
  });

  final String day;
  final double value;
  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: Align(
            alignment: Alignment.bottomCenter,
            child: FractionallySizedBox(
              heightFactor: value,
              widthFactor: 0.78,
              child: Tooltip(
                message: label,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: highlighted
                        ? AppColors.secondary
                        : AppColors.secondaryContainer.withValues(alpha: 0.82),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(8),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        LabelCaps(
          day,
          color: highlighted ? AppColors.primary : AppColors.onSurfaceVariant,
        ),
      ],
    );
  }
}

class PastEarningsSection extends StatelessWidget {
  const PastEarningsSection({required this.earnings, super.key});

  final List<EarningsEntry> earnings;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'Past Earnings',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.filter_list_rounded, size: 18),
              label: const Text('Filter'),
            ),
          ],
        ),
        const SizedBox(height: 8),
        for (final earning in earnings) ...[
          EarningsEntryCard(entry: earning),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.secondary,
              side: const BorderSide(color: AppColors.outline, width: 1.5),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('View Older Transactions'),
          ),
        ),
      ],
    );
  }
}

class EarningsEntryCard extends StatelessWidget {
  const EarningsEntryCard({required this.entry, super.key});

  final EarningsEntry entry;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: cardDecoration().copyWith(
        border: Border.all(color: AppColors.surfaceHigh),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(
            left: 0,
            right: null,
            child: SizedBox(width: 4, child: ColoredBox(color: entry.accent)),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLow,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.outline),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LabelCaps(entry.month),
                      Text(
                        entry.day,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        children: [
                          Text(
                            entry.from,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            color: AppColors.outline,
                            size: 16,
                          ),
                          Text(
                            entry.to,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 7),
                      Wrap(
                        spacing: 12,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.schedule_rounded,
                                color: AppColors.onSurfaceVariant,
                                size: 15,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                entry.time,
                                style: const TextStyle(
                                  color: AppColors.onSurfaceVariant,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceHigh,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: LabelCaps(entry.type),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      entry.amount,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.check_circle_rounded,
                          color: AppColors.success,
                          size: 15,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          entry.status,
                          style: const TextStyle(
                            color: AppColors.success,
                            fontSize: 14,
                          ),
                        ),
                      ],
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

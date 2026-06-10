import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/data/app_data_repository.dart';

class HomeNavItem {
  const HomeNavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
}

class DashboardStat {
  DashboardStat({required this.icon, required this.value, required this.label});

  final IconData icon;
  final String value;
  final String label;
}

class RouteStop {
  RouteStop({required this.city, required this.place});

  final String city;
  final String place;
}

class ActiveRideSummary {
  ActiveRideSummary({
    required this.origin,
    required this.destination,
    required this.bookedSeats,
    required this.totalSeats,
    required this.estimatedTotal,
    required this.departureText,
  });

  final RouteStop origin;
  final RouteStop destination;
  final int bookedSeats;
  final int totalSeats;
  final String estimatedTotal;
  final String departureText;
}

class DashboardInsight {
  DashboardInsight({
    required this.icon,
    required this.title,
    required this.message,
    this.dark = false,
  });

  final IconData icon;
  final String title;
  final String message;
  final bool dark;
}

class EarningsMiniStat {
  EarningsMiniStat({
    required this.icon,
    required this.title,
    required this.value,
    required this.background,
    required this.iconColor,
  });

  final IconData icon;
  final String title;
  final String value;
  final Color background;
  final Color iconColor;
}

class WeeklyEarningBar {
  WeeklyEarningBar({
    required this.day,
    required this.value,
    required this.label,
    this.highlighted = false,
  });

  final String day;
  final double value;
  final String label;
  final bool highlighted;
}

class EarningsEntry {
  EarningsEntry({
    required this.month,
    required this.day,
    required this.from,
    required this.to,
    required this.time,
    required this.type,
    required this.amount,
    required this.accent,
    required this.status,
  });

  final String month;
  final String day;
  final String from;
  final String to;
  final String time;
  final String type;
  final String amount;
  final Color accent;
  final String status;
}

class HomeViewModel extends ChangeNotifier {
  HomeViewModel({AppDataRepository? repository})
    : navItems = [
        HomeNavItem(
          label: 'Dashboard',
          icon: Icons.dashboard_outlined,
          activeIcon: Icons.dashboard_rounded,
        ),
        HomeNavItem(
          label: 'My Rides',
          icon: Icons.directions_car_outlined,
          activeIcon: Icons.directions_car_filled_rounded,
        ),
        HomeNavItem(
          label: 'Earnings',
          icon: Icons.payments_outlined,
          activeIcon: Icons.payments_rounded,
        ),
        HomeNavItem(
          label: 'Profile',
          icon: Icons.person_outline_rounded,
          activeIcon: Icons.person_rounded,
        ),
      ],
      dashboardStats = [
        DashboardStat(
          icon: Icons.star_rounded,
          value: '4.9',
          label: 'Weekly Rating',
        ),
        DashboardStat(
          icon: Icons.route_rounded,
          value: '124',
          label: 'Total Trips',
        ),
        DashboardStat(
          icon: Icons.check_circle_rounded,
          value: '98%',
          label: 'Acceptance',
        ),
        DashboardStat(
          icon: Icons.schedule_rounded,
          value: '32h',
          label: 'This Week',
        ),
      ],
      activeRide = ActiveRideSummary(
        origin: RouteStop(city: 'Islamabad', place: 'Blue Area, G-7'),
        destination: RouteStop(city: 'Karak', place: 'Main City Interchange'),
        bookedSeats: 3,
        totalSeats: 4,
        estimatedTotal: 'Rs. 3,200',
        departureText: 'Today, 04:30 PM',
      ),
      dashboardInsights = [
        DashboardInsight(
          icon: Icons.tips_and_updates_outlined,
          title: 'Earnings Insight',
          message:
              'Weekend demand is expected to be 40% higher in Karak. Post your return ride now.',
          dark: true,
        ),
        DashboardInsight(
          icon: Icons.security_outlined,
          title: 'Safety Checklist',
          message:
              'Ensure your vehicle inspection is up to date for premium badge eligibility.',
        ),
      ],
      earningsMiniStats = [
        EarningsMiniStat(
          icon: Icons.star_rounded,
          title: 'Rating',
          value: '4.95 / 5.0',
          background: AppColors.secondaryFixed,
          iconColor: AppColors.secondary,
        ),
        EarningsMiniStat(
          icon: Icons.speed_rounded,
          title: 'Completion',
          value: '98%',
          background: AppColors.warmSurface,
          iconColor: AppColors.warmText,
        ),
      ],
      weeklyEarnings = [
        WeeklyEarningBar(day: 'M', value: 0.60, label: 'PKR 5.2k'),
        WeeklyEarningBar(day: 'T', value: 0.45, label: 'PKR 3.8k'),
        WeeklyEarningBar(day: 'W', value: 0.85, label: 'PKR 7.1k'),
        WeeklyEarningBar(day: 'T', value: 0.70, label: 'PKR 5.9k'),
        WeeklyEarningBar(
          day: 'F',
          value: 0.95,
          label: 'PKR 8.0k',
          highlighted: true,
        ),
        WeeklyEarningBar(day: 'S', value: 0.40, label: 'PKR 3.4k'),
        WeeklyEarningBar(day: 'S', value: 0.30, label: 'PKR 2.5k'),
      ],
      pastEarnings = [
        EarningsEntry(
          month: 'May',
          day: '18',
          from: 'Lahore',
          to: 'Islamabad',
          time: '08:30 AM',
          type: 'Fixed Fare',
          amount: 'PKR 4,200',
          accent: AppColors.secondary,
          status: 'Paid',
        ),
        EarningsEntry(
          month: 'May',
          day: '17',
          from: 'Sialkot',
          to: 'Lahore',
          time: '04:15 PM',
          type: 'Economy',
          amount: 'PKR 2,850',
          accent: AppColors.mutedGold,
          status: 'Paid',
        ),
        EarningsEntry(
          month: 'May',
          day: '17',
          from: 'Faisalabad',
          to: 'Multan',
          time: '09:00 AM',
          type: 'Premium',
          amount: 'PKR 6,120',
          accent: AppColors.secondary,
          status: 'Paid',
        ),
      ] {
    if (repository != null) {
      loadFromFirebase(repository);
    }
  }

  List<HomeNavItem> navItems;
  List<DashboardStat> dashboardStats;
  ActiveRideSummary activeRide;
  List<DashboardInsight> dashboardInsights;
  List<EarningsMiniStat> earningsMiniStats;
  List<WeeklyEarningBar> weeklyEarnings;
  List<EarningsEntry> pastEarnings;

  String dashboardDateLabel = 'Monday, October 23';
  String todayEarningsLabel = "Today's Earnings";
  String todayEarningsAmount = 'Rs. 4,500';
  String earningsChangeLabel = '+12% vs Yesterday';
  String currentBalance = 'PKR 42,850.00';
  String weeklySummaryRange = 'May 12 - May 18, 2024';

  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void selectTab(int index) {
    if (index < 0 || index >= navItems.length) return;
    if (index == _selectedIndex) return;
    _selectedIndex = index;
    notifyListeners();
  }

  HomeData get data => HomeData(
    navItems: navItems,
    dashboardStats: dashboardStats,
    activeRide: activeRide,
    dashboardInsights: dashboardInsights,
    earningsMiniStats: earningsMiniStats,
    weeklyEarnings: weeklyEarnings,
    pastEarnings: pastEarnings,
    dashboardDateLabel: dashboardDateLabel,
    todayEarningsLabel: todayEarningsLabel,
    todayEarningsAmount: todayEarningsAmount,
    earningsChangeLabel: earningsChangeLabel,
    currentBalance: currentBalance,
    weeklySummaryRange: weeklySummaryRange,
  );

  Future<void> loadFromFirebase(AppDataRepository repository) async {
    try {
      final remoteData = await repository.loadHomeData();
      if (remoteData == null) {
        await repository.saveHomeData(data);
        return;
      }

      navItems = remoteData.navItems.isEmpty ? navItems : remoteData.navItems;
      dashboardStats = remoteData.dashboardStats.isEmpty
          ? dashboardStats
          : remoteData.dashboardStats;
      activeRide = remoteData.activeRide;
      dashboardInsights = remoteData.dashboardInsights.isEmpty
          ? dashboardInsights
          : remoteData.dashboardInsights;
      earningsMiniStats = remoteData.earningsMiniStats.isEmpty
          ? earningsMiniStats
          : remoteData.earningsMiniStats;
      weeklyEarnings = remoteData.weeklyEarnings.isEmpty
          ? weeklyEarnings
          : remoteData.weeklyEarnings;
      pastEarnings = remoteData.pastEarnings.isEmpty
          ? pastEarnings
          : remoteData.pastEarnings;
      dashboardDateLabel = remoteData.dashboardDateLabel.isEmpty
          ? dashboardDateLabel
          : remoteData.dashboardDateLabel;
      todayEarningsLabel = remoteData.todayEarningsLabel.isEmpty
          ? todayEarningsLabel
          : remoteData.todayEarningsLabel;
      todayEarningsAmount = remoteData.todayEarningsAmount.isEmpty
          ? todayEarningsAmount
          : remoteData.todayEarningsAmount;
      earningsChangeLabel = remoteData.earningsChangeLabel.isEmpty
          ? earningsChangeLabel
          : remoteData.earningsChangeLabel;
      currentBalance = remoteData.currentBalance.isEmpty
          ? currentBalance
          : remoteData.currentBalance;
      weeklySummaryRange = remoteData.weeklySummaryRange.isEmpty
          ? weeklySummaryRange
          : remoteData.weeklySummaryRange;
      notifyListeners();
    } catch (_) {
      // Keep bundled defaults when Firebase is unavailable.
    }
  }

  Future<void> saveToFirebase(AppDataRepository repository) {
    return repository.saveHomeData(data);
  }
}

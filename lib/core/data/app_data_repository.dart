import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../../features/driver_registration/view_model/driver_registration_view_model.dart';
import '../../features/home/view_model/home_view_model.dart';
import '../../features/post_ride/view_model/post_ride_view_model.dart';

class HomeData {
  HomeData({
    required this.navItems,
    required this.dashboardStats,
    required this.activeRide,
    required this.dashboardInsights,
    required this.earningsMiniStats,
    required this.weeklyEarnings,
    required this.pastEarnings,
    required this.dashboardDateLabel,
    required this.todayEarningsLabel,
    required this.todayEarningsAmount,
    required this.earningsChangeLabel,
    required this.currentBalance,
    required this.weeklySummaryRange,
  });

  final List<HomeNavItem> navItems;
  final List<DashboardStat> dashboardStats;
  final ActiveRideSummary activeRide;
  final List<DashboardInsight> dashboardInsights;
  final List<EarningsMiniStat> earningsMiniStats;
  final List<WeeklyEarningBar> weeklyEarnings;
  final List<EarningsEntry> pastEarnings;
  final String dashboardDateLabel;
  final String todayEarningsLabel;
  final String todayEarningsAmount;
  final String earningsChangeLabel;
  final String currentBalance;
  final String weeklySummaryRange;
}

class PostRideData {
  PostRideData({
    required this.vehicles,
    required this.popularRoutes,
    required this.fareSummary,
    required this.journeyPreview,
    required this.manageRide,
    required this.passengers,
  });

  final List<RideVehicleOption> vehicles;
  final List<PopularRoute> popularRoutes;
  final FareSummary fareSummary;
  final RideRouteDetails journeyPreview;
  final ManageRideDetails manageRide;
  final List<RidePassenger> passengers;
}

class DriverRegistrationData {
  DriverRegistrationData({
    required this.cities,
    required this.manufacturingYears,
    required this.bottomNavItems,
    this.selectedCity,
    this.selectedYear,
    this.approvalStatus = 'draft',
    this.submittedAt,
    this.approvedAt,
    this.profilePhotoUrl,
    this.vehiclePhotoUrl,
    this.vehicleRegistrationUrl,
  });

  final List<String> cities;
  final List<String> manufacturingYears;
  final List<RegistrationNavItem> bottomNavItems;
  final String? selectedCity;
  final String? selectedYear;
  final String approvalStatus;
  final DateTime? submittedAt;
  final DateTime? approvedAt;
  final String? profilePhotoUrl;
  final String? vehiclePhotoUrl;
  final String? vehicleRegistrationUrl;
}

abstract class AppDataRepository {
  Future<HomeData?> loadHomeData();
  Future<PostRideData?> loadPostRideData();
  Future<DriverRegistrationData?> loadDriverRegistrationData();
  Future<void> saveHomeData(HomeData data);
  Future<void> savePostRideData(PostRideData data);
  Future<void> saveDriverRegistrationData(DriverRegistrationData data);
}

class NoopAppDataRepository implements AppDataRepository {
  @override
  Future<HomeData?> loadHomeData() async => null;

  @override
  Future<PostRideData?> loadPostRideData() async => null;

  @override
  Future<DriverRegistrationData?> loadDriverRegistrationData() async => null;

  @override
  Future<void> saveHomeData(HomeData data) async {}

  @override
  Future<void> savePostRideData(PostRideData data) async {}

  @override
  Future<void> saveDriverRegistrationData(DriverRegistrationData data) async {}
}

class FirestoreAppDataRepository implements AppDataRepository {
  FirestoreAppDataRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  DocumentReference<Map<String, dynamic>> get _homeDoc =>
      _firestore.collection('app_config').doc('home');
  DocumentReference<Map<String, dynamic>> get _postRideDoc =>
      _firestore.collection('app_config').doc('post_ride');
  DocumentReference<Map<String, dynamic>> get _driverRegistrationDoc =>
      _firestore.collection('app_config').doc('driver_registration');

  @override
  Future<HomeData?> loadHomeData() async {
    final snapshot = await _homeDoc.get();
    final data = snapshot.data();
    if (data == null) return null;
    return _homeDataFromJson(data);
  }

  @override
  Future<PostRideData?> loadPostRideData() async {
    final snapshot = await _postRideDoc.get();
    final data = snapshot.data();
    if (data == null) return null;
    return _postRideDataFromJson(data);
  }

  @override
  Future<DriverRegistrationData?> loadDriverRegistrationData() async {
    final snapshot = await _driverRegistrationDoc.get();
    final data = snapshot.data();
    if (data == null) return null;
    return _driverRegistrationDataFromJson(data);
  }

  @override
  Future<void> saveHomeData(HomeData data) =>
      _homeDoc.set(_homeDataToJson(data));

  @override
  Future<void> savePostRideData(PostRideData data) =>
      _postRideDoc.set(_postRideDataToJson(data));

  @override
  Future<void> saveDriverRegistrationData(DriverRegistrationData data) =>
      _driverRegistrationDoc.set(_driverRegistrationDataToJson(data));
}

int _colorValue(Color color) => color.toARGB32();
Color _colorFromValue(Object? value, Color fallback) {
  if (value is int) return AppColors.fromValue(value);
  return fallback;
}

List<Map<String, dynamic>> _jsonList(List<dynamic> value) => value
    .whereType<Map>()
    .map((item) => Map<String, dynamic>.from(item))
    .toList();

HomeData _homeDataFromJson(Map<String, dynamic> json) {
  final activeRideJson = Map<String, dynamic>.from(json['activeRide'] as Map);
  return HomeData(
    navItems: _jsonList(
      json['navItems'] as List? ?? [],
    ).map(_homeNavItemFromJson).toList(),
    dashboardStats: _jsonList(
      json['dashboardStats'] as List? ?? [],
    ).map(_dashboardStatFromJson).toList(),
    activeRide: _activeRideSummaryFromJson(activeRideJson),
    dashboardInsights: _jsonList(
      json['dashboardInsights'] as List? ?? [],
    ).map(_dashboardInsightFromJson).toList(),
    earningsMiniStats: _jsonList(
      json['earningsMiniStats'] as List? ?? [],
    ).map(_earningsMiniStatFromJson).toList(),
    weeklyEarnings: _jsonList(
      json['weeklyEarnings'] as List? ?? [],
    ).map(_weeklyEarningBarFromJson).toList(),
    pastEarnings: _jsonList(
      json['pastEarnings'] as List? ?? [],
    ).map(_earningsEntryFromJson).toList(),
    dashboardDateLabel: json['dashboardDateLabel'] as String? ?? '',
    todayEarningsLabel: json['todayEarningsLabel'] as String? ?? '',
    todayEarningsAmount: json['todayEarningsAmount'] as String? ?? '',
    earningsChangeLabel: json['earningsChangeLabel'] as String? ?? '',
    currentBalance: json['currentBalance'] as String? ?? '',
    weeklySummaryRange: json['weeklySummaryRange'] as String? ?? '',
  );
}

Map<String, dynamic> _homeDataToJson(HomeData data) => {
  'navItems': data.navItems.map(_homeNavItemToJson).toList(),
  'dashboardStats': data.dashboardStats.map(_dashboardStatToJson).toList(),
  'activeRide': _activeRideSummaryToJson(data.activeRide),
  'dashboardInsights': data.dashboardInsights
      .map(_dashboardInsightToJson)
      .toList(),
  'earningsMiniStats': data.earningsMiniStats
      .map(_earningsMiniStatToJson)
      .toList(),
  'weeklyEarnings': data.weeklyEarnings.map(_weeklyEarningBarToJson).toList(),
  'pastEarnings': data.pastEarnings.map(_earningsEntryToJson).toList(),
  'dashboardDateLabel': data.dashboardDateLabel,
  'todayEarningsLabel': data.todayEarningsLabel,
  'todayEarningsAmount': data.todayEarningsAmount,
  'earningsChangeLabel': data.earningsChangeLabel,
  'currentBalance': data.currentBalance,
  'weeklySummaryRange': data.weeklySummaryRange,
  'updatedAt': FieldValue.serverTimestamp(),
};

PostRideData _postRideDataFromJson(Map<String, dynamic> json) => PostRideData(
  vehicles: _jsonList(
    json['vehicles'] as List? ?? [],
  ).map(_rideVehicleFromJson).toList(),
  popularRoutes: _jsonList(
    json['popularRoutes'] as List? ?? [],
  ).map(_popularRouteFromJson).toList(),
  fareSummary: _fareSummaryFromJson(
    Map<String, dynamic>.from(json['fareSummary'] as Map),
  ),
  journeyPreview: _rideRouteDetailsFromJson(
    Map<String, dynamic>.from(json['journeyPreview'] as Map),
  ),
  manageRide: _manageRideDetailsFromJson(
    Map<String, dynamic>.from(json['manageRide'] as Map),
  ),
  passengers: _jsonList(
    json['passengers'] as List? ?? [],
  ).map(_ridePassengerFromJson).toList(),
);

Map<String, dynamic> _postRideDataToJson(PostRideData data) => {
  'vehicles': data.vehicles.map(_rideVehicleToJson).toList(),
  'popularRoutes': data.popularRoutes.map(_popularRouteToJson).toList(),
  'fareSummary': _fareSummaryToJson(data.fareSummary),
  'journeyPreview': _rideRouteDetailsToJson(data.journeyPreview),
  'manageRide': _manageRideDetailsToJson(data.manageRide),
  'passengers': data.passengers.map(_ridePassengerToJson).toList(),
  'updatedAt': FieldValue.serverTimestamp(),
};

DriverRegistrationData _driverRegistrationDataFromJson(
  Map<String, dynamic> json,
) => DriverRegistrationData(
  cities: List<String>.from(json['cities'] as List? ?? []),
  manufacturingYears: List<String>.from(
    json['manufacturingYears'] as List? ?? [],
  ),
  bottomNavItems: _jsonList(
    json['bottomNavItems'] as List? ?? [],
  ).map(_registrationNavItemFromJson).toList(),
  selectedCity: json['selectedCity'] as String?,
  selectedYear: json['selectedYear'] as String?,
  approvalStatus:
      json['approvalStatus'] as String? ??
      ((json['isApproved'] as bool? ?? false) ? 'approved' : 'draft'),
  submittedAt: _dateTimeFromJson(json['submittedAt']),
  approvedAt: _dateTimeFromJson(json['approvedAt']),
  profilePhotoUrl: json['profilePhotoUrl'] as String?,
  vehiclePhotoUrl: json['vehiclePhotoUrl'] as String?,
  vehicleRegistrationUrl: json['vehicleRegistrationUrl'] as String?,
);

Map<String, dynamic> _driverRegistrationDataToJson(
  DriverRegistrationData data,
) => {
  'cities': data.cities,
  'manufacturingYears': data.manufacturingYears,
  'bottomNavItems': data.bottomNavItems
      .map(_registrationNavItemToJson)
      .toList(),
  'selectedCity': data.selectedCity,
  'selectedYear': data.selectedYear,
  'approvalStatus': data.approvalStatus,
  'submittedAt': data.submittedAt == null
      ? null
      : Timestamp.fromDate(data.submittedAt!),
  'approvedAt': data.approvedAt == null
      ? null
      : Timestamp.fromDate(data.approvedAt!),
  'profilePhotoUrl': data.profilePhotoUrl,
  'vehiclePhotoUrl': data.vehiclePhotoUrl,
  'vehicleRegistrationUrl': data.vehicleRegistrationUrl,
  'updatedAt': FieldValue.serverTimestamp(),
};

DateTime? _dateTimeFromJson(Object? value) {
  if (value is Timestamp) return value.toDate();
  if (value is DateTime) return value;
  return null;
}

HomeNavItem _homeNavItemFromJson(Map<String, dynamic> json) => HomeNavItem(
  label: json['label'] as String? ?? '',
  icon: IconData(
    json['icon'] as int? ?? Icons.circle.codePoint,
    fontFamily: 'MaterialIcons',
  ),
  activeIcon: IconData(
    json['activeIcon'] as int? ?? Icons.circle.codePoint,
    fontFamily: 'MaterialIcons',
  ),
);
Map<String, dynamic> _homeNavItemToJson(HomeNavItem item) => {
  'label': item.label,
  'icon': item.icon.codePoint,
  'activeIcon': item.activeIcon.codePoint,
};

DashboardStat _dashboardStatFromJson(Map<String, dynamic> json) =>
    DashboardStat(
      icon: IconData(
        json['icon'] as int? ?? Icons.circle.codePoint,
        fontFamily: 'MaterialIcons',
      ),
      value: json['value'] as String? ?? '',
      label: json['label'] as String? ?? '',
    );
Map<String, dynamic> _dashboardStatToJson(DashboardStat item) => {
  'icon': item.icon.codePoint,
  'value': item.value,
  'label': item.label,
};

RouteStop _routeStopFromJson(Map<String, dynamic> json) => RouteStop(
  city: json['city'] as String? ?? '',
  place: json['place'] as String? ?? '',
);
Map<String, dynamic> _routeStopToJson(RouteStop stop) => {
  'city': stop.city,
  'place': stop.place,
};

ActiveRideSummary _activeRideSummaryFromJson(Map<String, dynamic> json) =>
    ActiveRideSummary(
      origin: _routeStopFromJson(
        Map<String, dynamic>.from(json['origin'] as Map),
      ),
      destination: _routeStopFromJson(
        Map<String, dynamic>.from(json['destination'] as Map),
      ),
      bookedSeats: json['bookedSeats'] as int? ?? 0,
      totalSeats: json['totalSeats'] as int? ?? 0,
      estimatedTotal: json['estimatedTotal'] as String? ?? '',
      departureText: json['departureText'] as String? ?? '',
    );
Map<String, dynamic> _activeRideSummaryToJson(ActiveRideSummary item) => {
  'origin': _routeStopToJson(item.origin),
  'destination': _routeStopToJson(item.destination),
  'bookedSeats': item.bookedSeats,
  'totalSeats': item.totalSeats,
  'estimatedTotal': item.estimatedTotal,
  'departureText': item.departureText,
};

DashboardInsight _dashboardInsightFromJson(Map<String, dynamic> json) =>
    DashboardInsight(
      icon: IconData(
        json['icon'] as int? ?? Icons.circle.codePoint,
        fontFamily: 'MaterialIcons',
      ),
      title: json['title'] as String? ?? '',
      message: json['message'] as String? ?? '',
      dark: json['dark'] as bool? ?? false,
    );
Map<String, dynamic> _dashboardInsightToJson(DashboardInsight item) => {
  'icon': item.icon.codePoint,
  'title': item.title,
  'message': item.message,
  'dark': item.dark,
};

EarningsMiniStat _earningsMiniStatFromJson(Map<String, dynamic> json) =>
    EarningsMiniStat(
      icon: IconData(
        json['icon'] as int? ?? Icons.circle.codePoint,
        fontFamily: 'MaterialIcons',
      ),
      title: json['title'] as String? ?? '',
      value: json['value'] as String? ?? '',
      background: _colorFromValue(json['background'], AppColors.white),
      iconColor: _colorFromValue(json['iconColor'], AppColors.black),
    );
Map<String, dynamic> _earningsMiniStatToJson(EarningsMiniStat item) => {
  'icon': item.icon.codePoint,
  'title': item.title,
  'value': item.value,
  'background': _colorValue(item.background),
  'iconColor': _colorValue(item.iconColor),
};

WeeklyEarningBar _weeklyEarningBarFromJson(Map<String, dynamic> json) =>
    WeeklyEarningBar(
      day: json['day'] as String? ?? '',
      value: (json['value'] as num?)?.toDouble() ?? 0,
      label: json['label'] as String? ?? '',
      highlighted: json['highlighted'] as bool? ?? false,
    );
Map<String, dynamic> _weeklyEarningBarToJson(WeeklyEarningBar item) => {
  'day': item.day,
  'value': item.value,
  'label': item.label,
  'highlighted': item.highlighted,
};

EarningsEntry _earningsEntryFromJson(Map<String, dynamic> json) =>
    EarningsEntry(
      month: json['month'] as String? ?? '',
      day: json['day'] as String? ?? '',
      from: json['from'] as String? ?? '',
      to: json['to'] as String? ?? '',
      time: json['time'] as String? ?? '',
      type: json['type'] as String? ?? '',
      amount: json['amount'] as String? ?? '',
      accent: _colorFromValue(json['accent'], AppColors.secondary),
      status: json['status'] as String? ?? '',
    );
Map<String, dynamic> _earningsEntryToJson(EarningsEntry item) => {
  'month': item.month,
  'day': item.day,
  'from': item.from,
  'to': item.to,
  'time': item.time,
  'type': item.type,
  'amount': item.amount,
  'accent': _colorValue(item.accent),
  'status': item.status,
};

RideVehicleOption _rideVehicleFromJson(Map<String, dynamic> json) =>
    RideVehicleOption(
      name: json['name'] as String? ?? '',
      details: json['details'] as String? ?? '',
      tier: json['tier'] as String? ?? '',
    );
Map<String, dynamic> _rideVehicleToJson(RideVehicleOption item) => {
  'name': item.name,
  'details': item.details,
  'tier': item.tier,
};

PopularRoute _popularRouteFromJson(Map<String, dynamic> json) => PopularRoute(
  label: json['label'] as String? ?? '',
  departure: json['departure'] as String? ?? '',
  arrival: json['arrival'] as String? ?? '',
);
Map<String, dynamic> _popularRouteToJson(PopularRoute item) => {
  'label': item.label,
  'departure': item.departure,
  'arrival': item.arrival,
};

FareSummary _fareSummaryFromJson(Map<String, dynamic> json) => FareSummary(
  label: json['label'] as String? ?? '',
  badge: json['badge'] as String? ?? '',
  amount: json['amount'] as String? ?? '',
  suffix: json['suffix'] as String? ?? '',
  note: json['note'] as String? ?? '',
);
Map<String, dynamic> _fareSummaryToJson(FareSummary item) => {
  'label': item.label,
  'badge': item.badge,
  'amount': item.amount,
  'suffix': item.suffix,
  'note': item.note,
};

RideRouteDetails _rideRouteDetailsFromJson(Map<String, dynamic> json) =>
    RideRouteDetails(
      originCity: json['originCity'] as String? ?? '',
      originPlace: json['originPlace'] as String? ?? '',
      destinationCity: json['destinationCity'] as String? ?? '',
      destinationPlace: json['destinationPlace'] as String? ?? '',
    );
Map<String, dynamic> _rideRouteDetailsToJson(RideRouteDetails item) => {
  'originCity': item.originCity,
  'originPlace': item.originPlace,
  'destinationCity': item.destinationCity,
  'destinationPlace': item.destinationPlace,
};

ManageRideDetails _manageRideDetailsFromJson(Map<String, dynamic> json) =>
    ManageRideDetails(
      status: json['status'] as String? ?? '',
      title: json['title'] as String? ?? '',
      time: json['time'] as String? ?? '',
      date: json['date'] as String? ?? '',
      route: _rideRouteDetailsFromJson(
        Map<String, dynamic>.from(json['route'] as Map),
      ),
      seatsFilledLabel: json['seatsFilledLabel'] as String? ?? '',
    );
Map<String, dynamic> _manageRideDetailsToJson(ManageRideDetails item) => {
  'status': item.status,
  'title': item.title,
  'time': item.time,
  'date': item.date,
  'route': _rideRouteDetailsToJson(item.route),
  'seatsFilledLabel': item.seatsFilledLabel,
};

RidePassenger _ridePassengerFromJson(Map<String, dynamic> json) =>
    RidePassenger(
      name: json['name'] as String? ?? '',
      rating: json['rating'] as String? ?? '',
      rides: json['rides'] as String? ?? '',
      seat: json['seat'] as String? ?? '',
      initials: json['initials'] as String? ?? '',
      color: _colorFromValue(json['color'], AppColors.white),
    );
Map<String, dynamic> _ridePassengerToJson(RidePassenger item) => {
  'name': item.name,
  'rating': item.rating,
  'rides': item.rides,
  'seat': item.seat,
  'initials': item.initials,
  'color': _colorValue(item.color),
};

RegistrationNavItem _registrationNavItemFromJson(Map<String, dynamic> json) =>
    RegistrationNavItem(
      icon: IconData(
        json['icon'] as int? ?? Icons.circle.codePoint,
        fontFamily: 'MaterialIcons',
      ),
      label: json['label'] as String? ?? '',
    );
Map<String, dynamic> _registrationNavItemToJson(RegistrationNavItem item) => {
  'icon': item.icon.codePoint,
  'label': item.label,
};

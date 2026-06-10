import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/data/app_data_repository.dart';

class RideVehicleOption {
  const RideVehicleOption({
    required this.name,
    required this.details,
    required this.tier,
  });

  final String name;
  final String details;
  final String tier;
}

class PopularRoute {
  PopularRoute({
    required this.label,
    required this.departure,
    required this.arrival,
  });

  final String label;
  final String departure;
  final String arrival;
}

class FareSummary {
  FareSummary({
    required this.label,
    required this.badge,
    required this.amount,
    required this.suffix,
    required this.note,
  });

  final String label;
  final String badge;
  final String amount;
  final String suffix;
  final String note;
}

class RideRouteDetails {
  RideRouteDetails({
    required this.originCity,
    required this.originPlace,
    required this.destinationCity,
    required this.destinationPlace,
  });

  final String originCity;
  final String originPlace;
  final String destinationCity;
  final String destinationPlace;
}

class ManageRideDetails {
  ManageRideDetails({
    required this.status,
    required this.title,
    required this.time,
    required this.date,
    required this.route,
    required this.seatsFilledLabel,
  });

  final String status;
  final String title;
  final String time;
  final String date;
  final RideRouteDetails route;
  final String seatsFilledLabel;
}

class RidePassenger {
  RidePassenger({
    required this.name,
    required this.rating,
    required this.rides,
    required this.seat,
    required this.initials,
    required this.color,
  });

  final String name;
  final String rating;
  final String rides;
  final String seat;
  final String initials;
  final Color color;
}

class PostRideViewModel extends ChangeNotifier {
  PostRideViewModel({AppDataRepository? repository})
    : vehicles = [
        RideVehicleOption(
          name: 'Honda Civic 2021',
          details: 'White - LEA-4521',
          tier: 'Premium',
        ),
        RideVehicleOption(
          name: 'Toyota Corolla 2019',
          details: 'Silver - RN-890',
          tier: 'Standard',
        ),
      ],
      popularRoutes = [
        PopularRoute(
          label: 'Lahore to Islamabad',
          departure: 'Lahore',
          arrival: 'Islamabad',
        ),
        PopularRoute(
          label: 'Karachi to Hyderabad',
          departure: 'Karachi',
          arrival: 'Hyderabad',
        ),
      ],
      fareSummary = FareSummary(
        label: 'Calculated Fare (per seat)',
        badge: 'Fixed Fare',
        amount: 'Rs. 2,450',
        suffix: ' / passenger',
        note:
            "Fare is optimized based on your 'Premium' vehicle category and the 320km route distance.",
      ),
      journeyPreview = RideRouteDetails(
        originCity: 'Lahore',
        originPlace: 'Thokar Niaz Baig Terminal',
        destinationCity: 'Islamabad',
        destinationPlace: 'G-11 Markaz',
      ),
      manageRide = ManageRideDetails(
        status: 'Active Trip',
        title: 'Lahore to Islamabad',
        time: '09:30 AM',
        date: 'Today, 24 Oct',
        route: RideRouteDetails(
          originCity: 'Lahore',
          originPlace: 'Thokar Niaz Baig Terminal',
          destinationCity: 'Islamabad',
          destinationPlace: 'Faizabad Interchange',
        ),
        seatsFilledLabel: '3 / 4 Seats Filled',
      ),
      passengers = [
        RidePassenger(
          name: 'Ahmed Ali',
          rating: '4.9',
          rides: '12 Rides',
          seat: '4A',
          initials: 'AA',
          color: AppColors.secondaryFixed,
        ),
        RidePassenger(
          name: 'Sara Khan',
          rating: '5.0',
          rides: '5 Rides',
          seat: '2B',
          initials: 'SK',
          color: AppColors.surfaceHigh,
        ),
        RidePassenger(
          name: 'Bilal Siddiqui',
          rating: '4.7',
          rides: '28 Rides',
          seat: '1A',
          initials: 'BS',
          color: AppColors.warmSurface,
        ),
      ] {
    if (repository != null) {
      loadFromFirebase(repository);
    }
  }

  List<RideVehicleOption> vehicles;
  List<PopularRoute> popularRoutes;
  FareSummary fareSummary;
  RideRouteDetails journeyPreview;
  ManageRideDetails manageRide;
  List<RidePassenger> passengers;

  final minAvailableSeats = 1;
  final maxAvailableSeats = 7;

  int _selectedVehicleIndex = 0;
  int _availableSeats = 3;

  int get selectedVehicleIndex => _selectedVehicleIndex;
  int get availableSeats => _availableSeats;

  void selectVehicle(int index) {
    if (index < 0 || index >= vehicles.length) return;
    if (index == _selectedVehicleIndex) return;
    _selectedVehicleIndex = index;
    notifyListeners();
  }

  void incrementSeats() {
    if (_availableSeats >= maxAvailableSeats) return;
    _availableSeats++;
    notifyListeners();
  }

  void decrementSeats() {
    if (_availableSeats <= minAvailableSeats) return;
    _availableSeats--;
    notifyListeners();
  }

  PostRideData get data => PostRideData(
    vehicles: vehicles,
    popularRoutes: popularRoutes,
    fareSummary: fareSummary,
    journeyPreview: journeyPreview,
    manageRide: manageRide,
    passengers: passengers,
  );

  Future<void> loadFromFirebase(AppDataRepository repository) async {
    try {
      final remoteData = await repository.loadPostRideData();
      if (remoteData == null) {
        await repository.savePostRideData(data);
        return;
      }

      vehicles = remoteData.vehicles.isEmpty ? vehicles : remoteData.vehicles;
      popularRoutes = remoteData.popularRoutes.isEmpty
          ? popularRoutes
          : remoteData.popularRoutes;
      fareSummary = remoteData.fareSummary;
      journeyPreview = remoteData.journeyPreview;
      manageRide = remoteData.manageRide;
      passengers = remoteData.passengers.isEmpty
          ? passengers
          : remoteData.passengers;
      if (_selectedVehicleIndex >= vehicles.length) {
        _selectedVehicleIndex = vehicles.isEmpty ? -1 : 0;
      }
      notifyListeners();
    } catch (_) {
      // Keep bundled defaults when Firebase is unavailable.
    }
  }

  Future<void> saveToFirebase(AppDataRepository repository) {
    return repository.savePostRideData(data);
  }
}

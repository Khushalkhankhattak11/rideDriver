import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/data/app_data_repository.dart';

class RegistrationNavItem {
  RegistrationNavItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

class DriverRegistrationViewModel extends ChangeNotifier {
  DriverRegistrationViewModel({
    AppDataRepository? repository,
    FirebaseStorage? storage,
    ImagePicker? imagePicker,
  }) : cities = ['Islamabad', 'Lahore', 'Karachi', 'Rawalpindi', 'Peshawar'],
       manufacturingYears = ['2024', '2023', '2022', '2021', '2020', '2019'],
       bottomNavItems = [
         RegistrationNavItem(
           icon: Icons.directions_car_filled_outlined,
           label: 'Details',
         ),
         RegistrationNavItem(icon: Icons.layers_outlined, label: 'Tier'),
         RegistrationNavItem(
           icon: Icons.upload_file_outlined,
           label: 'Documents',
         ),
         RegistrationNavItem(icon: Icons.verified_outlined, label: 'Status'),
       ] {
    _repository = repository;
    _storage = storage;
    _imagePicker = imagePicker ?? ImagePicker();
    if (repository != null) {
      loadFromFirebase(repository);
    }
  }

  AppDataRepository? _repository;
  FirebaseStorage? _storage;
  late final ImagePicker _imagePicker;

  List<String> cities;
  List<String> manufacturingYears;
  List<RegistrationNavItem> bottomNavItems;

  String? selectedCity;
  String? selectedYear;
  String approvalStatus = 'draft';
  DateTime? submittedAt;
  DateTime? approvedAt;
  String? profilePhotoUrl;
  String? vehiclePhotoUrl;
  String? vehicleRegistrationUrl;
  String? profilePhotoPath;
  String? vehiclePhotoPath;
  String? vehicleRegistrationPath;
  bool isUploadingProfilePhoto = false;
  bool isUploadingVehiclePhoto = false;
  bool isUploadingVehicleRegistration = false;

  bool get isSubmitted => approvalStatus == 'submitted';
  bool get isApproved => approvalStatus == 'approved';
  bool get canEditApplication => !isApproved;
  bool get hasRequiredUploads =>
      profilePhotoUrl != null &&
      vehiclePhotoUrl != null &&
      vehicleRegistrationUrl != null;

  void updateCity(String? value) {
    selectedCity = value;
    notifyListeners();
    saveToFirebase();
  }

  void updateYear(String? value) {
    selectedYear = value;
    notifyListeners();
    saveToFirebase();
  }

  DriverRegistrationData get data => DriverRegistrationData(
    cities: cities,
    manufacturingYears: manufacturingYears,
    bottomNavItems: bottomNavItems,
    selectedCity: selectedCity,
    selectedYear: selectedYear,
    approvalStatus: approvalStatus,
    submittedAt: submittedAt,
    approvedAt: approvedAt,
    profilePhotoUrl: profilePhotoUrl,
    vehiclePhotoUrl: vehiclePhotoUrl,
    vehicleRegistrationUrl: vehicleRegistrationUrl,
  );

  Future<void> loadFromFirebase(AppDataRepository repository) async {
    try {
      final remoteData = await repository.loadDriverRegistrationData();
      if (remoteData == null) {
        await repository.saveDriverRegistrationData(data);
        return;
      }

      cities = remoteData.cities.isEmpty ? cities : remoteData.cities;
      manufacturingYears = remoteData.manufacturingYears.isEmpty
          ? manufacturingYears
          : remoteData.manufacturingYears;
      bottomNavItems = remoteData.bottomNavItems.isEmpty
          ? bottomNavItems
          : remoteData.bottomNavItems;
      selectedCity = remoteData.selectedCity;
      selectedYear = remoteData.selectedYear;
      approvalStatus = remoteData.approvalStatus;
      submittedAt = remoteData.submittedAt;
      approvedAt = remoteData.approvedAt;
      profilePhotoUrl = remoteData.profilePhotoUrl;
      vehiclePhotoUrl = remoteData.vehiclePhotoUrl;
      vehicleRegistrationUrl = remoteData.vehicleRegistrationUrl;
      notifyListeners();
    } catch (_) {
      // Keep bundled defaults when Firebase is unavailable.
    }
  }

  Future<void> saveToFirebase([AppDataRepository? repository]) async {
    try {
      await (repository ?? _repository)?.saveDriverRegistrationData(data);
    } catch (_) {
      // User input remains local if Firebase is unavailable.
    }
  }

  Future<void> submitForReview() async {
    if (!hasRequiredUploads) {
      throw StateError(
        'Profile photo, vehicle photo, and vehicle registration are required.',
      );
    }
    approvalStatus = 'submitted';
    submittedAt ??= DateTime.now();
    notifyListeners();
    await saveToFirebase();
  }

  Future<void> saveDraft() async {
    if (!isSubmitted && !isApproved) {
      approvalStatus = 'draft';
    }
    notifyListeners();
    await saveToFirebase();
  }

  Future<void> refreshApprovalStatus() async {
    final repository = _repository;
    if (repository == null) return;
    await loadFromFirebase(repository);
  }

  Future<void> pickProfilePhoto(ImageSource source) {
    return _pickAndUpload(
      source: source,
      folder: 'profile_photos',
      onUploading: (value) => isUploadingProfilePhoto = value,
      onUploaded: (path, url) {
        profilePhotoPath = path;
        profilePhotoUrl = url;
      },
    );
  }

  Future<void> pickVehiclePhoto(ImageSource source) {
    return _pickAndUpload(
      source: source,
      folder: 'vehicle_photos',
      onUploading: (value) => isUploadingVehiclePhoto = value,
      onUploaded: (path, url) {
        vehiclePhotoPath = path;
        vehiclePhotoUrl = url;
      },
    );
  }

  Future<void> pickVehicleRegistration(ImageSource source) {
    return _pickAndUpload(
      source: source,
      folder: 'vehicle_registration',
      onUploading: (value) => isUploadingVehicleRegistration = value,
      onUploaded: (path, url) {
        vehicleRegistrationPath = path;
        vehicleRegistrationUrl = url;
      },
    );
  }

  Future<void> _pickAndUpload({
    required ImageSource source,
    required String folder,
    required ValueChanged<bool> onUploading,
    required void Function(String path, String url) onUploaded,
  }) async {
    final picked = await _imagePicker.pickImage(
      source: source,
      imageQuality: 82,
      maxWidth: 1800,
    );
    if (picked == null) return;

    onUploading(true);
    notifyListeners();

    try {
      final url = await _uploadPickedImage(picked, folder);
      onUploaded(picked.path, url);
      await saveToFirebase();
    } finally {
      onUploading(false);
      notifyListeners();
    }
  }

  Future<String> _uploadPickedImage(XFile file, String folder) async {
    final storage = _storage ?? FirebaseStorage.instance;
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final extension = file.name.split('.').last;
    final ref = storage.ref(
      'driver_registration/$folder/$timestamp.$extension',
    );
    await ref.putFile(File(file.path));
    return ref.getDownloadURL();
  }
}

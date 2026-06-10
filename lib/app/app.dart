import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_colors.dart';
import '../core/constants/app_constants.dart';
import '../core/data/app_data_repository.dart';
import '../features/driver_registration/view/driver_registration_screens.dart';
import '../features/driver_registration/view_model/driver_registration_view_model.dart';
import '../features/home/view/home_screen.dart';
import '../features/home/view_model/home_view_model.dart';
import '../features/post_ride/view/post_ride_screens.dart';
import '../features/post_ride/view_model/post_ride_view_model.dart';
import '../features/splash/view/splash_screen.dart';
import '../features/splash/view_model/splash_view_model.dart';
import 'app_routes.dart';

class LinkRidersApp extends StatelessWidget {
  const LinkRidersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AppDataRepository>(
          create: (_) => Firebase.apps.isEmpty
              ? NoopAppDataRepository()
              : FirestoreAppDataRepository(),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              SplashViewModel(repository: context.read<AppDataRepository>()),
        ),
        ChangeNotifierProvider(
          create: (context) => DriverRegistrationViewModel(
            repository: context.read<AppDataRepository>(),
          ),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              HomeViewModel(repository: context.read<AppDataRepository>()),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              PostRideViewModel(repository: context.read<AppDataRepository>()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: AppConstants.appName,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: AppColors.secondary),
          scaffoldBackgroundColor: AppColors.surface,
          useMaterial3: true,
        ),
        initialRoute: AppRoutes.splash,
        routes: {
          AppRoutes.splash: (_) => const SplashScreen(),
          AppRoutes.home: (_) => const HomeScreen(),
          AppRoutes.driverRegistration: (_) => const DriverRegistrationScreen(),
          AppRoutes.vehicleRegistration: (_) =>
              const VehicleRegistrationScreen(),
          AppRoutes.documentUpload: (_) => const DocumentUploadScreen(),
          AppRoutes.registrationSubmitted: (_) =>
              const RegistrationSubmittedScreen(),
          AppRoutes.postRideDetails: (_) => const PostRideDetailsScreen(),
          AppRoutes.postRideVehicle: (_) => const PostRideVehicleScreen(),
          AppRoutes.manageRide: (_) => const ManageRideScreen(),
        },
      ),
    );
  }
}

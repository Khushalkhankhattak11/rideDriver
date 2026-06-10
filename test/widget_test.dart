import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:rides/app/app.dart';
import 'package:rides/app/app_routes.dart';
import 'package:rides/features/home/view/home_screen.dart';
import 'package:rides/features/home/view_model/home_view_model.dart';
import 'package:rides/features/post_ride/view/post_ride_screens.dart';
import 'package:rides/features/post_ride/view_model/post_ride_view_model.dart';

void main() {
  testWidgets('shows splash screen before opening driver registration', (
    tester,
  ) async {
    await tester.pumpWidget(const LinkRidersApp());

    expect(find.text('Link Riders'), findsOneWidget);
    expect(find.text('Ride smarter. Arrive easier.'), findsOneWidget);
    expect(find.text('STEP 1 OF 3'), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('STEP 1 OF 3'), findsOneWidget);
    expect(find.text('Profile Photo'), findsOneWidget);
  });

  testWidgets('opens post ride flow from dashboard', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => HomeViewModel()),
          ChangeNotifierProvider(create: (_) => PostRideViewModel()),
        ],
        child: MaterialApp(
          initialRoute: AppRoutes.home,
          routes: {
            AppRoutes.home: (_) => const HomeScreen(),
            AppRoutes.postRideDetails: (_) => const PostRideDetailsScreen(),
            AppRoutes.postRideVehicle: (_) => const PostRideVehicleScreen(),
            AppRoutes.manageRide: (_) => const ManageRideScreen(),
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('post_ride_dashboard_button')),
      findsOneWidget,
    );

    await tester.tap(find.byKey(const ValueKey('post_ride_dashboard_button')));
    await tester.pumpAndSettle();
    expect(find.text('Offer a Ride'), findsOneWidget);
    expect(find.text('DEPARTURE CITY'), findsOneWidget);

    await tester.tap(find.text('Next Step'));
    await tester.pumpAndSettle();

    expect(find.text('Select your vehicle'), findsOneWidget);
    expect(find.text('Publish Ride'), findsOneWidget);

    await tester.tap(find.text('Publish Ride'));
    await tester.pumpAndSettle();

    expect(find.text('Manage Ride'), findsOneWidget);
    expect(find.text('Confirmed Passengers'), findsOneWidget);
  });
}

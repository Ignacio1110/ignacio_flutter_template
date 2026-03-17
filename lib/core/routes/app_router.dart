import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:my_app/features/_example/view/example_page.dart';

/// Root navigator key for the app.
final rootNavigatorKey = GlobalKey<NavigatorState>();

/// Listens to a [Stream] and calls [notifyListeners] on each emit.
/// Used with GoRouter's [refreshListenable] for reactive navigation.
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListener = notifyListeners;
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final VoidCallback notifyListener;
  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

/// Builds the app router.
///
/// TODO: Add your auth bloc and onboarding service for redirect logic.
GoRouter buildRouter({
  required FirebaseAnalytics analytics,
}) {
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    observers: [
      FirebaseAnalyticsObserver(analytics: analytics),
    ],
    initialLocation: ExamplePage.path,

    // TODO: Add refreshListenable for auth stream
    // refreshListenable: GoRouterRefreshStream(authBloc.stream),

    // TODO: Add redirect logic for authentication
    // redirect: (context, state) { ... },

    routes: [
      // TODO: Replace with your actual routes
      GoRoute(
        path: ExamplePage.path,
        builder: (context, state) => const ExamplePage(),
      ),

      // TODO: Add StatefulShellRoute for bottom navigation
      // StatefulShellRoute.indexedStack(
      //   builder: (context, state, navigationShell) {
      //     return ScaffoldWithNavBar(navigationShell: navigationShell);
      //   },
      //   branches: [ ... ],
      // ),
    ],
  );
}

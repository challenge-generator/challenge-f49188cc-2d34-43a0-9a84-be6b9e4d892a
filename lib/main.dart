/// Documento que describe los conceptos fundamentales de la analítica en aplicaciones móviles y su aplicación en la interfaz de usuario.
/// La analítica en apps se basa en event tracking para registrar acciones del usuario, analizar user behavior,
/// medir UI interaction y tomar data-driven decisions para optimizar la experiencia.
/// 
/// Documento que propone una analytics strategy para integrar la analítica en la interfaz de usuario y describe 
/// cómo se pueden utilizar los datos para mejorar la user experience improvement mediante data collection points 
/// y el seguimiento de KPIs.
import 'package:flutter/material.dart';
import 'package:mocktail/mocktail.dart';

import 'core/constants/analytics_constants.dart';
import 'data/services/analytics_service.dart';
import 'data/services/user_behavior_tracker.dart';
import 'presentation/mixins/analytics_ui_mixin.dart';
import 'domain/ports/analytics_client.dart';

class MockAnalyticsClient extends Mock implements AnalyticsClient {}

void main() {
  final mockClient = MockAnalyticsClient();
  final analyticsService = AnalyticsService(mockClient);
  final userBehaviorTracker = UserBehaviorTracker(analyticsService);

  runApp(MyApp(
    analyticsService: analyticsService,
    userBehaviorTracker: userBehaviorTracker,
  ));
}

class MyApp extends StatelessWidget {
  final AnalyticsService analyticsService;
  final UserBehaviorTracker userBehaviorTracker;

  const MyApp({
    super.key,
    required this.analyticsService,
    required this.userBehaviorTracker,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Analytics Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomeScreen(
        analyticsService: analyticsService,
        userBehaviorTracker: userBehaviorTracker,
      ),
      navigatorObservers: [
        AnalyticsNavigatorObserver(analyticsService),
      ],
    );
  }
}

class HomeScreen extends StatelessWidget implements AnalyticsUIMixin {
  final AnalyticsService analyticsService;
  final UserBehaviorTracker userBehaviorTracker;

  const HomeScreen({
    super.key,
    required this.analyticsService,
    required this.userBehaviorTracker,
  });

  @override
  AnalyticsService get analyticsService => this.analyticsService;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Analytics Tracking Demo'),
            ElevatedButton(
              onPressed: () async {
                await trackButtonClick('demo_button');
              },
              child: const Text('Track Event'),
            ),
          ],
        ),
      ),
    );
  }
}

class AnalyticsNavigatorObserver extends NavigatorObserver {
  final AnalyticsService _analyticsService;

  AnalyticsNavigatorObserver(this._analyticsService);

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final screenName = route.settings.name ?? AnalyticsConstants.DEFAULT_SCREEN_NAME;
    _analyticsService.trackEvent(
      AnalyticsEvent.screenView(screenName),
    );
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final screenName = route.settings.name ?? AnalyticsConstants.DEFAULT_SCREEN_NAME;
    _analyticsService.trackEvent(
      AnalyticsEvent.create(
        name: AnalyticsConstants.SCREEN_EXIT,
        properties: {AnalyticsConstants.PROP_SCREEN_NAME: screenName},
      ),
    );
    super.didPop(route, previousRoute);
  }
}
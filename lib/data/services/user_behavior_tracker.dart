// TODO(reto): archivo stubbeado; implementa los cuerpos.
import '../../domain/models/analytics_event.dart';
import 'analytics_service.dart';

class UserBehaviorTracker {
  final AnalyticsService _analyticsService;

  UserBehaviorTracker(this._analyticsService);

  Future<void> trackUserJourney(List<String> screensVisited) async {
    throw UnimplementedError('TODO(reto): trackUserJourney');
  }

  Future<void> trackScreenSequence(List<String> screens) async {
    throw UnimplementedError('TODO(reto): trackScreenSequence');
  }

  Future<void> trackFunnelCompletion(String funnelName, List<String> completedSteps) async {
    throw UnimplementedError('TODO(reto): trackFunnelCompletion');
  }
}
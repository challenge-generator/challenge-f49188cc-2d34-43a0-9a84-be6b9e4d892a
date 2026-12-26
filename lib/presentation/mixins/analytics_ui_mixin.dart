// TODO(reto): archivo stubbeado; implementa los cuerpos.
import '../../domain/models/analytics_event.dart';
import '../../data/services/analytics_service.dart';

mixin AnalyticsUIMixin {
  AnalyticsService get analyticsService;

  Future<void> trackButtonClick(
    String buttonName, {
    Map<String, dynamic> properties = const {},
  }) async {
    throw UnimplementedError('TODO(reto): trackButtonClick');
  }

  Future<void> trackScreenView(String screenName) async {
    throw UnimplementedError('TODO(reto): trackScreenView');
  }
}
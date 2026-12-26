// TODO(reto): archivo stubbeado; implementa los cuerpos.
import '../../domain/models/analytics_event.dart';
import '../../domain/ports/analytics_client.dart';

class AnalyticsService {
  final AnalyticsClient _client;

  AnalyticsService(this._client);

  Future<void> trackEvent(AnalyticsEvent event) async {
    throw UnimplementedError('TODO(reto): trackEvent');
  }

  Future<void> identifyUser(String userId, {Map<String, dynamic>? traits}) async {
    throw UnimplementedError('TODO(reto): identifyUser');
  }

  Future<void> trackTiming(String eventName, Duration duration, {Map<String, dynamic>? properties}) async {
    throw UnimplementedError('TODO(reto): trackTiming');
  }

  Future<void> trackScreenView(String screenName) async {
    throw UnimplementedError('TODO(reto): trackScreenView');
  }
}
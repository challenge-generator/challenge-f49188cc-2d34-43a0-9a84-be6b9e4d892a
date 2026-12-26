/// Puerto abstracto para el cliente de analítica.
/// Define el contrato que deben implementar todos los clientes de analítica.
abstract class AnalyticsClient {
  /// Envía un evento de analítica al servicio correspondiente.
  /// [event]: El evento a enviar, con nombre y propiedades.
  ///
  /// Retorna un [Future] que se completa cuando el evento ha sido enviado.
  /// Puede lanzar excepciones si el envío falla.
  Future<void> trackEvent(AnalyticsEvent event);

  /// Identifica al usuario actual con propiedades adicionales.
  /// [userId]: Identificador único del usuario.
  /// [properties]: Propiedades adicionales del usuario (ej: email, nombre).
  ///
  /// Retorna un [Future] que se completa cuando la identificación ha sido registrada.
  Future<void> identifyUser(String userId, {Map<String, dynamic>? properties});

  /// Registra el tiempo que tarda una operación.
  /// [eventName]: Nombre del evento de temporización.
  /// [duration]: Duración en milisegundos.
  /// [properties]: Propiedades adicionales para el evento.
  ///
  /// Retorna un [Future] que se completa cuando el evento ha sido registrado.
  Future<void> trackTiming(
    String eventName,
    Duration duration, {
    Map<String, dynamic>? properties,
  });

  /// Registra un evento de vista de pantalla.
  /// [screenName]: Nombre de la pantalla.
  /// [properties]: Propiedades adicionales para el evento.
  ///
  /// Retorna un [Future] que se completa cuando el evento ha sido registrado.
  Future<void> trackScreenView(
    String screenName, {
    Map<String, dynamic>? properties,
  });
}
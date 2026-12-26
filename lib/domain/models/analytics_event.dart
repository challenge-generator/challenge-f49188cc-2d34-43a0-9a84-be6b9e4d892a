/// Modelo inmutable que representa un evento de analítica.
/// Contiene validación para asegurar que los eventos tengan la estructura correcta.
class AnalyticsEvent {
  final String name;
  final Map<String, dynamic> properties;
  final DateTime timestamp;

  /// Constructor privado para forzar el uso de la fábrica.
  const AnalyticsEvent._({
    required this.name,
    required this.properties,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  /// Fábrica para crear un evento de analítica con validación.
  /// Lanza [ArgumentError] si el nombre está vacío o las propiedades son inválidas.
  factory AnalyticsEvent.create({
    required String name,
    Map<String, dynamic>? properties,
    DateTime? timestamp,
  }) {
    if (name.trim().isEmpty) {
      throw ArgumentError('El nombre del evento no puede estar vacío');
    }

    // Validar que las propiedades no contengan valores nulos
    final validatedProperties = properties ?? {};
    for (final entry in validatedProperties.entries) {
      if (entry.value == null) {
        throw ArgumentError('La propiedad "${entry.key}" no puede ser nula');
      }
    }

    return AnalyticsEvent._(
      name: name,
      properties: validatedProperties,
      timestamp: timestamp,
    );
  }

  /// Convierte el evento a un formato compatible con la mayoría de servicios de analítica.
  Map<String, dynamic> toJson() {
    return {
      'event': name,
      'properties': properties,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  /// Crea un evento de vista de pantalla.
  factory AnalyticsEvent.screenView({
    required String screenName,
    Map<String, dynamic>? additionalProperties,
  }) {
    return AnalyticsEvent.create(
      name: AnalyticsConstants.SCREEN_VIEW,
      properties: {
        AnalyticsConstants.PROP_SCREEN_NAME: screenName,
        ...?additionalProperties,
      },
    );
  }

  /// Crea un evento de clic en botón.
  factory AnalyticsEvent.buttonClick({
    required String buttonName,
    String? screenName,
    Map<String, dynamic>? additionalProperties,
  }) {
    return AnalyticsEvent.create(
      name: AnalyticsConstants.BUTTON_CLICK,
      properties: {
        AnalyticsConstants.PROP_BUTTON_NAME: buttonName,
        if (screenName != null)
          AnalyticsConstants.PROP_SCREEN_NAME: screenName,
        ...?additionalProperties,
      },
    );
  }

  /// Crea un evento de error de red.
  factory AnalyticsEvent.networkError({
    required String errorMessage,
    int? errorCode,
    String? screenName,
    Map<String, dynamic>? additionalProperties,
  }) {
    return AnalyticsEvent.create(
      name: AnalyticsConstants.NETWORK_ERROR,
      properties: {
        AnalyticsConstants.PROP_ERROR_MESSAGE: errorMessage,
        if (errorCode != null) AnalyticsConstants.PROP_ERROR_CODE: errorCode,
        if (screenName != null)
          AnalyticsConstants.PROP_SCREEN_NAME: screenName,
        ...?additionalProperties,
      },
    );
  }

  /// Crea un evento de compra iniciada.
  factory AnalyticsEvent.purchaseInitiated({
    required String itemId,
    required double value,
    required String currency,
    String? itemCategory,
    Map<String, dynamic>? additionalProperties,
  }) {
    return AnalyticsEvent.create(
      name: AnalyticsConstants.PURCHASE_INITIATED,
      properties: {
        AnalyticsConstants.PROP_ITEM_ID: itemId,
        AnalyticsConstants.PROP_VALUE: value,
        AnalyticsConstants.PROP_CURRENCY: currency,
        if (itemCategory != null)
          AnalyticsConstants.PROP_ITEM_CATEGORY: itemCategory,
        ...?additionalProperties,
      },
    );
  }
}
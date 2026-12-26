/// Constantes para nombres de eventos de analítica.
/// Estos nombres se utilizan para estandarizar los eventos rastreados en la aplicación.
class AnalyticsConstants {
  // Eventos de pantalla
  static const String SCREEN_VIEW = 'screen_view';
  static const String SCREEN_ENTER = 'screen_enter';
  static const String SCREEN_EXIT = 'screen_exit';

  // Eventos de interacción del usuario
  static const String BUTTON_CLICK = 'button_click';
  static const String FORM_SUBMIT = 'form_submit';
  static const String ITEM_SELECT = 'item_select';
  static const String SWIPE_ACTION = 'swipe_action';

  // Eventos de rendimiento
  static const String APP_START = 'app_start';
  static const String APP_CRASH = 'app_crash';
  static const String NETWORK_REQUEST = 'network_request';
  static const String NETWORK_ERROR = 'network_error';

  // Eventos de negocio
  static const String PURCHASE_INITIATED = 'purchase_initiated';
  static const String PURCHASE_COMPLETED = 'purchase_completed';
  static const String ADD_TO_CART = 'add_to_cart';
  static const String REMOVE_FROM_CART = 'remove_from_cart';

  // Propiedades comunes de eventos
  static const String PROP_SCREEN_NAME = 'screen_name';
  static const String PROP_BUTTON_NAME = 'button_name';
  static const String PROP_ITEM_ID = 'item_id';
  static const String PROP_ITEM_CATEGORY = 'item_category';
  static const String PROP_ERROR_MESSAGE = 'error_message';
  static const String PROP_ERROR_CODE = 'error_code';
  static const String PROP_DURATION_MS = 'duration_ms';
  static const String PROP_VALUE = 'value';
  static const String PROP_CURRENCY = 'currency';

  // Valores predeterminados
  static const String DEFAULT_SCREEN_NAME = 'unknown_screen';
  static const String DEFAULT_BUTTON_NAME = 'unknown_button';
  static const String DEFAULT_ITEM_ID = 'unknown_id';
  static const String DEFAULT_ERROR_MESSAGE = 'unknown_error';
}
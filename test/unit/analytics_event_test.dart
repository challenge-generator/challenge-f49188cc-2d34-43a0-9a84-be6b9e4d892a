import 'package:flutter_test/flutter_test.dart';
import 'package:reto/domain/models/analytics_event.dart';
import 'package:reto/core/constants/analytics_constants.dart';

void main() {
  group('AnalyticsEvent', () {
    group('creación básica', () {
      test('crear evento con nombre y propiedades válidas', () {
        final event = AnalyticsEvent.create(
          name: 'test_event',
          properties: {'key': 'value'},
        );

        expect(event.name, equals('test_event'));
        expect(event.properties, containsPair('key', 'value'));
        expect(event.timestamp, isNotNull);
      });

      test('crear evento con timestamp personalizado', () {
        final customTimestamp = DateTime(2024, 1, 15, 10, 30);
        final event = AnalyticsEvent.create(
          name: 'test_event',
          timestamp: customTimestamp,
        );

        expect(event.timestamp, equals(customTimestamp));
      });

      test('crear evento sin propiedades usa mapa vacío', () {
        final event = AnalyticsEvent.create(name: 'test_event');

        expect(event.properties, isEmpty);
      });
    });

    group('validación de nombre', () {
      test('lanza ArgumentError cuando nombre está vacío', () {
        expect(
          () => AnalyticsEvent.create(name: ''),
          throwsA(isA<ArgumentError>()),
        );
      });

      test('lanza ArgumentError cuando nombre solo tiene espacios', () {
        expect(
          () => AnalyticsEvent.create(name: '   '),
          throwsA(isA<ArgumentError>()),
        );
      });

      test('lanza ArgumentError cuando nombre tiene solo tabs', () {
        expect(
          () => AnalyticsEvent.create(name: '\t\t'),
          throwsA(isA<ArgumentError>()),
        );
      });

      test('nombre con espacios en extremos se trimmea correctamente', () {
        final event = AnalyticsEvent.create(name: '  test_event  ');

        expect(event.name, equals('test_event'));
      });
    });

    group('validación de propiedades', () {
      test('lanza ArgumentError cuando propiedad tiene valor nulo', () {
        expect(
          () => AnalyticsEvent.create(
            name: 'test_event',
            properties: {'null_key': null},
          ),
          throwsA(isA<ArgumentError>()),
        );
      });

      test('lanza ArgumentError con mensaje de propiedad específica', () {
        expect(
          () => AnalyticsEvent.create(
            name: 'test_event',
            properties: {'mi_propiedad': null},
          ),
          throwsA(
            predicate<ArgumentError>(
              (e) => e.message.toString().contains('mi_propiedad'),
            ),
          ),
        );
      });

      test('propiedades con valores válidos se aceptan', () {
        final event = AnalyticsEvent.create(
          name: 'test_event',
          properties: {
            'string_value': 'hola',
            'int_value': 42,
            'double_value': 3.14,
            'bool_value': true,
            'list_value': [1, 2, 3],
            'map_value': {'nested': 'value'},
          },
        );

        expect(event.properties.length, equals(6));
      });
    });

    group('método toJson', () {
      test('convierte evento a formato JSON válido', () {
        final timestamp = DateTime(2024, 1, 15, 10, 30);
        final event = AnalyticsEvent.create(
          name: 'test_event',
          properties: {'key': 'value'},
          timestamp: timestamp,
        );

        final json = event.toJson();

        expect(json['event'], equals('test_event'));
        expect(json['properties'], containsPair('key', 'value'));
        expect(json['timestamp'], equals(timestamp.toIso8601String()));
      });

      test('toJson incluye todas las propiedades del evento', () {
        final event = AnalyticsEvent.create(
          name: 'complex_event',
          properties: {
            'user_id': 'user_123',
            'action': 'purchase',
            'amount': 99.99,
          },
        );

        final json = event.toJson();

        expect(json.keys, containsAll(['event', 'properties', 'timestamp']));
        expect(json['properties']['user_id'], equals('user_123'));
        expect(json['properties']['action'], equals('purchase'));
        expect(json['properties']['amount'], equals(99.99));
      });
    });

    group('fábrica screenView', () {
      test('crea evento de vista de pantalla correctamente', () {
        final event = AnalyticsEvent.screenView(screenName: 'HomeScreen');

        expect(event.name, equals(AnalyticsConstants.SCREEN_VIEW));
        expect(
          event.properties[AnalyticsConstants.PROP_SCREEN_NAME],
          equals('HomeScreen'),
        );
      });

      test('screenView acepta propiedades adicionales', () {
        final event = AnalyticsEvent.screenView(
          screenName: 'ProductDetail',
          additionalProperties: {'product_id': 'ABC123'},
        );

        expect(
          event.properties[AnalyticsConstants.PROP_SCREEN_NAME],
          equals('ProductDetail'),
        );
        expect(event.properties['product_id'], equals('ABC123'));
      });

      test('screenView con propiedades adicionales incluye screenName', () {
        final event = AnalyticsEvent.screenView(
          screenName: 'CartScreen',
          additionalProperties: {'items_count': 5},
        );

        expect(event.properties.length, equals(2));
        expect(
          event.properties[AnalyticsConstants.PROP_SCREEN_NAME],
          equals('CartScreen'),
        );
        expect(event.properties['items_count'], equals(5));
      });
    });

    group('fábrica buttonClick', () {
      test('crea evento de clic en botón correctamente', () {
        final event = AnalyticsEvent.buttonClick(buttonName: 'BuyButton');

        expect(event.name, equals(AnalyticsConstants.BUTTON_CLICK));
        expect(
          event.properties[AnalyticsConstants.PROP_BUTTON_NAME],
          equals('BuyButton'),
        );
      });

      test('buttonClick incluye screenName cuando se proporciona', () {
        final event = AnalyticsEvent.buttonClick(
          buttonName: 'SubmitForm',
          screenName: 'FormScreen',
        );

        expect(
          event.properties[AnalyticsConstants.PROP_BUTTON_NAME],
          equals('SubmitForm'),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_SCREEN_NAME],
          equals('FormScreen'),
        );
      });

      test('buttonClick sin screenName no incluye esa propiedad', () {
        final event = AnalyticsEvent.buttonClick(buttonName: 'CloseButton');

        expect(event.properties.containsKey(AnalyticsConstants.PROP_SCREEN_NAME), isFalse);
      });

      test('buttonClick acepta propiedades adicionales', () {
        final event = AnalyticsEvent.buttonClick(
          buttonName: 'AddToCart',
          screenName: 'ProductScreen',
          additionalProperties: {'product_price': 29.99},
        );

        expect(event.properties.length, equals(3));
        expect(event.properties['product_price'], equals(29.99));
      });
    });

    group('fábrica networkError', () {
      test('crea evento de error de red correctamente', () {
        final event = AnalyticsEvent.networkError(
          errorMessage: 'Connection timeout',
        );

        expect(event.name, equals(AnalyticsConstants.NETWORK_ERROR));
        expect(
          event.properties[AnalyticsConstants.PROP_ERROR_MESSAGE],
          equals('Connection timeout'),
        );
      });

      test('networkError incluye errorCode cuando se proporciona', () {
        final event = AnalyticsEvent.networkError(
          errorMessage: 'Server error',
          errorCode: 500,
        );

        expect(
          event.properties[AnalyticsConstants.PROP_ERROR_CODE],
          equals(500),
        );
      });

      test('networkError incluye screenName cuando se proporciona', () {
        final event = AnalyticsEvent.networkError(
          errorMessage: 'Network unavailable',
          screenName: 'ProfileScreen',
        );

        expect(
          event.properties[AnalyticsConstants.PROP_SCREEN_NAME],
          equals('ProfileScreen'),
        );
      });

      test('networkError combina todas las propiedades opcionales', () {
        final event = AnalyticsEvent.networkError(
          errorMessage: 'Bad request',
          errorCode: 400,
          screenName: 'CheckoutScreen',
          additionalProperties: {'retry_count': 3},
        );

        expect(event.properties.length, equals(4));
        expect(
          event.properties[AnalyticsConstants.PROP_ERROR_MESSAGE],
          equals('Bad request'),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_ERROR_CODE],
          equals(400),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_SCREEN_NAME],
          equals('CheckoutScreen'),
        );
        expect(event.properties['retry_count'], equals(3));
      });
    });

    group('fábrica purchaseInitiated', () {
      test('crea evento de compra iniciada correctamente', () {
        final event = AnalyticsEvent.purchaseInitiated(
          itemId: 'item_123',
          value: 99.99,
          currency: 'USD',
        );

        expect(event.name, equals(AnalyticsConstants.PURCHASE_INITIATED));
        expect(
          event.properties[AnalyticsConstants.PROP_ITEM_ID],
          equals('item_123'),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_VALUE],
          equals(99.99),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_CURRENCY],
          equals('USD'),
        );
      });

      test('purchaseInitiated incluye itemCategory cuando se proporciona', () {
        final event = AnalyticsEvent.purchaseInitiated(
          itemId: 'item_456',
          value: 49.50,
          currency: 'EUR',
          itemCategory: 'Electronics',
        );

        expect(
          event.properties[AnalyticsConstants.PROP_ITEM_CATEGORY],
          equals('Electronics'),
        );
      });

      test('purchaseInitiated acepta propiedades adicionales', () {
        final event = AnalyticsEvent.purchaseInitiated(
          itemId: 'item_789',
          value: 150.00,
          currency: 'GBP',
          additionalProperties: {'payment_method': 'credit_card'},
        );

        expect(event.properties.length, equals(4));
        expect(event.properties['payment_method'], equals('credit_card'));
      });

      test('purchaseInitiated con todos los campos opcionales', () {
        final event = AnalyticsEvent.purchaseInitiated(
          itemId: 'item_abc',
          value: 200.00,
          currency: 'JPY',
          itemCategory: 'Clothing',
          additionalProperties: {'discount_applied': true},
        );

        expect(event.properties.length, equals(5));
        expect(
          event.properties[AnalyticsConstants.PROP_ITEM_ID],
          equals('item_abc'),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_VALUE],
          equals(200.00),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_CURRENCY],
          equals('JPY'),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_ITEM_CATEGORY],
          equals('Clothing'),
        );
        expect(event.properties['discount_applied'], equals(true));
      });
    });

    group('inmutabilidad', () {
      test('las propiedades del evento no pueden ser modificadas después de creación', () {
        final event = AnalyticsEvent.create(
          name: 'test_event',
          properties: {'key': 'value'},
        );

        expect(
          () => event.properties['new_key'] = 'new_value',
          throwsA(anything),
        );
      });

      test('el nombre del evento no puede ser modificado después de creación', () {
        final event = AnalyticsEvent.create(name: 'test_event');

        expect(
          () => event.name = 'new_name',
          throwsA(anything),
        );
      });

      test('el timestamp del evento no puede ser modificado después de creación', () {
        final event = AnalyticsEvent.create(name: 'test_event');

        expect(
          () => event.timestamp = DateTime.now(),
          throwsA(anything),
        );
      });
    });

    group('casos extremos', () {
      test('crear evento con nombre muy largo', () {
        final longName = 'a' * 1000;
        final event = AnalyticsEvent.create(name: longName);

        expect(event.name.length, equals(1000));
      });

      test('crear evento con propiedades vacías pero válidas', () {
        final event = AnalyticsEvent.create(
          name: 'empty_props_event',
          properties: {},
        );

        expect(event.properties, isEmpty);
      });

      test('crear evento con propiedades que contienen objetos anidados', () {
        final nestedProps = {
          'user': {'id': 1, 'name': 'Test'},
          'metadata': {'version': '1.0.0', 'platform': 'mobile'},
        };

        final event = AnalyticsEvent.create(
          name: 'nested_event',
          properties: nestedProps,
        );

        expect(event.properties['user']['id'], equals(1));
        expect(event.properties['metadata']['platform'], equals('mobile'));
      });

      test('toJson preserva objetos anidados en propiedades', () {
        final nestedProps = {
          'user': {'id': 1, 'name': 'Test'},
        };

        final event = AnalyticsEvent.create(
          name: 'nested_event',
          properties: nestedProps,
        );

        final json = event.toJson();

        expect(json['properties']['user']['id'], equals(1));
      });
    });
  });
}
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plant/data/gbif_api.dart';
import 'package:plant/data/plant_api.dart';
import 'package:plant/data/wikipedia_api.dart';

/// A Dio that always fails as if the device were offline.
Dio _offlineDio() {
  return Dio()
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) => handler.reject(
          DioException.connectionError(
            requestOptions: options,
            reason: 'offline',
          ),
        ),
      ),
    );
}

void main() {
  test('offline lookup surfaces a network error, not "not found"', () async {
    final dio = _offlineDio();
    final api = PlantApi(
      wikipedia: WikipediaApi(dio: dio),
      gbif: GbifApi(dio: dio),
    );

    await expectLater(
      () => api.lookupByName('Monstera deliciosa'),
      throwsA(
        isA<PlantApiException>().having(
          (e) => e.kind,
          'kind',
          PlantApiError.network,
        ),
      ),
    );
  });
}

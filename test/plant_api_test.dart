import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:plant/data/gbif_api.dart';
import 'package:plant/data/plant_api.dart';
import 'package:plant/data/wikipedia_api.dart';

/// Routes requests by URL substring to canned responses.
Dio _routedDio(dynamic Function(String uri) route) {
  return Dio()
    ..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) => handler.resolve(
          Response<dynamic>(
            requestOptions: options,
            statusCode: 200,
            data: route(options.uri.toString()),
          ),
        ),
      ),
    );
}

void main() {
  test('rejects a non-plant that has a Wikipedia article (e.g. "bmw m3")',
      () async {
    final dio = _routedDio((uri) {
      if (uri.contains('opensearch')) {
        return <dynamic>['bmw m3', <dynamic>['BMW M3'], <dynamic>[], <dynamic>[]];
      }
      if (uri.contains('rest_v1/page/summary')) {
        return <String, dynamic>{
          'type': 'standard',
          'extract': 'The BMW M3 is a high-performance car.',
          'originalimage': {'source': 'http://example.test/bmw.jpg'},
        };
      }
      if (uri.contains('/species/match')) {
        // GBIF only matched up to the kingdom hint — not a real taxon.
        return <String, dynamic>{
          'matchType': 'HIGHERRANK',
          'usageKey': 6,
          'kingdom': 'Plantae',
          'canonicalName': 'Plantae',
        };
      }
      if (uri.contains('/species/search')) {
        return <String, dynamic>{'results': <dynamic>[]};
      }
      return <String, dynamic>{};
    });

    final api = PlantApi(
      wikipedia: WikipediaApi(dio: dio),
      gbif: GbifApi(dio: dio),
    );

    await expectLater(
      () => api.lookupByName('bmw m3'),
      throwsA(
        isA<PlantApiException>()
            .having((e) => e.kind, 'kind', PlantApiError.notFound),
      ),
    );
  });

  test('accepts a real plant identified by GBIF', () async {
    final dio = _routedDio((uri) {
      if (uri.contains('opensearch')) {
        return <dynamic>[
          'monstera',
          <dynamic>['Monstera deliciosa'],
          <dynamic>[],
          <dynamic>[],
        ];
      }
      if (uri.contains('rest_v1/page/summary')) {
        return <String, dynamic>{
          'type': 'standard',
          'extract': 'Monstera deliciosa is a flowering plant.',
          'originalimage': {'source': 'http://example.test/monstera.jpg'},
        };
      }
      if (uri.contains('/species/match')) {
        return <String, dynamic>{
          'matchType': 'EXACT',
          'usageKey': 2868241,
          'kingdom': 'Plantae',
          'kingdomKey': 6,
          'canonicalName': 'Monstera deliciosa',
        };
      }
      if (uri.contains('vernacularNames')) {
        return <String, dynamic>{
          'results': <dynamic>[
            {'vernacularName': 'Swiss cheese plant', 'language': 'eng'},
          ],
        };
      }
      if (uri.contains('parse')) {
        return <String, dynamic>{
          'parse': {'sections': <dynamic>[]},
        };
      }
      return <String, dynamic>{};
    });

    final api = PlantApi(
      wikipedia: WikipediaApi(dio: dio),
      gbif: GbifApi(dio: dio),
    );

    final plant = await api.lookupByName('monstera');
    expect(plant.scientificName, 'Monstera deliciosa');
    expect(plant.commonName, 'Swiss Cheese Plant');
    expect(plant.imageUrl, 'http://example.test/monstera.jpg');
  });
}

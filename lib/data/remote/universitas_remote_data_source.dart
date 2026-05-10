import 'package:dio/dio.dart';
import 'package:statement_management_riverpod/data/models/universitas_response.dart';
import 'package:statement_management_riverpod/utils/dio_client.dart';

class UniversitasRemoteDataSource {
  final DioClient dioClient;

  UniversitasRemoteDataSource(this.dioClient);

  Future<List<UniversitasResponse>> getUniversitas() async {
    try {
      final response = await dioClient.dio.get(
        '/search',
        queryParameters: {'country': 'Turkiye'},
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((e) => UniversitasResponse.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load universitas: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Failed to load universitas: ${e.message}');
    }
  }
}

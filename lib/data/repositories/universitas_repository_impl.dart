import 'package:statement_management_riverpod/data/models/universitas_response.dart';
import 'package:statement_management_riverpod/data/remote/universitas_remote_data_source.dart';
import 'package:statement_management_riverpod/domain/universitas_repository.dart';

class UniversitasRepositoryImpl implements UniversitasRepository {
  late final UniversitasRemoteDataSource remoteDataSource;
  // late final UniversitasLocalDataSource localDataSource;

  UniversitasRepositoryImpl({
    required this.remoteDataSource,
    // required this.localDataSource,
  });

  @override
  Future<List<UniversitasResponse>> getUniversitas() async {
    try {
      final response = await remoteDataSource.getUniversitas();
      // await localDataSource.saveUniversitas(response);
      return response;
    } catch (e) {
      throw Exception('Failed to load universitas: $e');
    }
  }

}
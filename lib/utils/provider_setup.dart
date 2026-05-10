import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:statement_management_riverpod/data/remote/universitas_remote_data_source.dart';
import 'package:statement_management_riverpod/data/repositories/universitas_repository_impl.dart';
import 'package:statement_management_riverpod/domain/universitas_repository.dart';
import 'package:statement_management_riverpod/utils/dio_client.dart';

final dioProvider = Provider<DioClient>((ref) => DioClient());

final universitasRemoteDataSourceProvider =
    Provider<UniversitasRemoteDataSource>(
      (ref) => UniversitasRemoteDataSource(ref.watch(dioProvider)),
    );

final universitasRepositoryProvider = Provider<UniversitasRepository>(
  (ref) => UniversitasRepositoryImpl(
    remoteDataSource: ref.watch(universitasRemoteDataSourceProvider),
  ),
);

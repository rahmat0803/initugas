import 'package:statement_management_riverpod/data/models/universitas_response.dart';

abstract class UniversitasRepository {
  Future<List<UniversitasResponse>> getUniversitas();
}
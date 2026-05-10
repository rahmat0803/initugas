import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:statement_management_riverpod/data/models/universitas_response.dart';
import 'package:statement_management_riverpod/utils/provider_setup.dart';

final universitasViewModelProvider =
    AsyncNotifierProvider<UniversitasViewModel, List<UniversitasResponse>>(
      UniversitasViewModel.new,
    );

class UniversitasViewModel extends AsyncNotifier<List<UniversitasResponse>> {
  @override
  FutureOr<List<UniversitasResponse>> build() async {
    return _fetchData();
  }

  Future<List<UniversitasResponse>> _fetchData() async {
    final repo = ref.read(universitasRepositoryProvider);
    return await repo.getUniversitas();
  }

  // Fungsi untuk Refresh
  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetchData());
  }
}

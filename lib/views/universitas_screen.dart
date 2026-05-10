import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:statement_management_riverpod/view_models/universitas_view_model.dart';

class UniversitasScreen extends ConsumerWidget {
  const UniversitasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(universitasViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Universitas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () =>
                ref.read(universitasViewModelProvider.notifier).refresh(),
          ),
        ],
      ),
      body: state.when(
        data: (universities) => universities.isEmpty
            ? const Center(child: Text('No universities'))
            : ListView.builder(
                itemCount: universities.length,
                itemBuilder: (context, index) {
                  final univ = universities[index];
                  return ListTile(
                    title: Text(univ.name),
                    subtitle: Text(univ.country),
                  );
                },
              ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('Error: $error')),
      ),
    );
  }
}

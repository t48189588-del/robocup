import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/observation_providers.dart';

class ObservationScreen extends ConsumerStatefulWidget {
  const ObservationScreen({super.key});

  @override
  ConsumerState<ObservationScreen> createState() => _ObservationScreenState();
}

class _ObservationScreenState extends ConsumerState<ObservationScreen> {
  final noteController = TextEditingController();

  int competitionId = 1;
  int? teamId;
  String mode = "judge";

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(observationRepositoryProvider);
    final observations = ref.watch(observationListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Observations"),
        actions: [
          IconButton(
            onPressed: () => ref.invalidate(observationListProvider),
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          // CREATE
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                DropdownButton<String>(
                  value: mode,
                  items: const [
                    DropdownMenuItem(value: "judge", child: Text("Judge")),
                    DropdownMenuItem(
                      value: "explorer",
                      child: Text("Explorer"),
                    ),
                  ],
                  onChanged: (v) => setState(() => mode = v!),
                ),
                TextField(
                  controller: noteController,
                  decoration: const InputDecoration(labelText: "Note"),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () async {
                    await repo.createObservation(
                      competitionId: competitionId,
                      teamId: teamId,
                      mode: mode,
                      note: noteController.text,
                    );

                    noteController.clear();
                    ref.invalidate(observationListProvider);
                  },
                  child: const Text("Create Observation"),
                ),
              ],
            ),
          ),

          const Divider(),

          // LIST
          Expanded(
            child: observations.when(
              data: (list) {
                if (list.isEmpty) {
                  return const Center(child: Text("No observations yet"));
                }

                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final o = list[index];
                    return ListTile(
                      title: Text("Mode: ${o.mode}"),
                      subtitle: Text(o.note ?? "No note"),
                      trailing: Text("T:${o.teamId ?? '-'}"),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text("Error: $e")),
            ),
          ),
        ],
      ),
    );
  }
}

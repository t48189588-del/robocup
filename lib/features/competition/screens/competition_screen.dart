import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/competition_providers.dart';

class CompetitionScreen extends ConsumerStatefulWidget {
  const CompetitionScreen({super.key});

  @override
  ConsumerState<CompetitionScreen> createState() => _CompetitionScreenState();
}

class _CompetitionScreenState extends ConsumerState<CompetitionScreen> {
  final nameController = TextEditingController();
  final leagueController = TextEditingController();
  final arenaController = TextEditingController();
  final shiftController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(competitionRepositoryProvider);
    final competitions = ref.watch(competitionListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Competitions'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.invalidate(competitionListProvider),
          ),
        ],
      ),
      body: Column(
        children: [
          // CREATE FORM
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                TextField(
                  controller: leagueController,
                  decoration: const InputDecoration(labelText: 'League'),
                ),
                TextField(
                  controller: arenaController,
                  decoration: const InputDecoration(labelText: 'Arena'),
                ),
                TextField(
                  controller: shiftController,
                  decoration: const InputDecoration(labelText: 'Shift'),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () async {
                    await repo.createCompetition(
                      name: nameController.text,
                      league: leagueController.text,
                      arena: arenaController.text,
                      shift: shiftController.text,
                    );

                    nameController.clear();
                    leagueController.clear();
                    arenaController.clear();
                    shiftController.clear();

                    ref.invalidate(competitionListProvider);
                  },
                  child: const Text('Save'),
                ),
              ],
            ),
          ),

          const Divider(),

          // LIST
          Expanded(
            child: competitions.when(
              data: (list) {
                if (list.isEmpty) {
                  return const Center(child: Text('No competitions yet'));
                }

                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final c = list[index];
                    return ListTile(
                      title: Text(c.name),
                      subtitle: Text('${c.league} • ${c.arena} • ${c.shift}'),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
            ),
          ),
        ],
      ),
    );
  }
}

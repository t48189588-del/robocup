import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/team_providers.dart';

class TeamScreen extends ConsumerStatefulWidget {
  const TeamScreen({super.key});

  @override
  ConsumerState<TeamScreen> createState() => _TeamScreenState();
}

class _TeamScreenState extends ConsumerState<TeamScreen> {
  final numberController = TextEditingController();
  final nameController = TextEditingController();
  final countryController = TextEditingController();

  int competitionId = 1; // temporary (we will fix later)

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(teamRepositoryProvider);
    final teams = ref.watch(teamListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Teams'),

        actions: [
          IconButton(
            onPressed: () => ref.invalidate(teamListProvider),
            icon: const Icon(Icons.refresh),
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
                  controller: numberController,
                  decoration: const InputDecoration(labelText: 'Team Number'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Team Name'),
                ),
                TextField(
                  controller: countryController,
                  decoration: const InputDecoration(labelText: 'Country'),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () async {
                    await repo.createTeam(
                      competitionId: competitionId,
                      number: int.parse(numberController.text),
                      name: nameController.text,
                      country: countryController.text,
                    );

                    numberController.clear();
                    nameController.clear();
                    countryController.clear();

                    ref.invalidate(teamListProvider);
                  },
                  child: const Text('Add Team'),
                ),
              ],
            ),
          ),

          const Divider(),

          // LIST
          Expanded(
            child: teams.when(
              data: (list) {
                if (list.isEmpty) {
                  return const Center(child: Text('No teams yet'));
                }

                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final t = list[index];
                    return ListTile(
                      title: Text('${t.number} - ${t.name}'),
                      subtitle: Text(t.country),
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

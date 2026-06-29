import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/observation_providers.dart';
import '../../../../core/database/app_database.dart';

class JudgeModeScreen extends ConsumerStatefulWidget {
  const JudgeModeScreen({super.key});

  @override
  ConsumerState<JudgeModeScreen> createState() => _JudgeModeScreenState();
}

DateTime? startTime;

class _JudgeModeScreenState extends ConsumerState<JudgeModeScreen> {
  int competitionId = 1;
  // int teamId = 1;
  List<Team> teams = [];
  Team? selectedTeam;
  @override
  void initState() {
    super.initState();
    _loadTeams();
    _startTimerLoop();
  }

  void _startTimerLoop() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted) return false;
      setState(() {});
      return active != null;
    });
  }

  Future<void> _loadTeams() async {
    final db = ref.read(appDatabaseProvider);
    final list = await db.select(db.teams).get();

    setState(() {
      teams = list;
      selectedTeam = null; // reset selection safely
    });
  }

  Observation? active;

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(observationRepositoryProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Judge Mode"),
        actions: [
          IconButton(
            icon: const Icon(Icons.bug_report),
            onPressed: () async {
              final db = ref.read(appDatabaseProvider);

              final existing = await db.select(db.teams).get();
              if (existing.isNotEmpty) return;

              await db
                  .into(db.teams)
                  .insert(
                    TeamsCompanion.insert(
                      competitionId: 1,
                      number: 101,
                      name: "Alpha Robotics",
                      country: "Japan",
                    ),
                  );

              await db
                  .into(db.teams)
                  .insert(
                    TeamsCompanion.insert(
                      competitionId: 1,
                      number: 102,
                      name: "Beta Mechanics",
                      country: "Germany",
                    ),
                  );

              await db
                  .into(db.teams)
                  .insert(
                    TeamsCompanion.insert(
                      competitionId: 1,
                      number: 103,
                      name: "Gamma Engineers",
                      country: "USA",
                    ),
                  );

              // ref.invalidate(teamListProvider);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text("DEBUG teams length: ${teams.length}"),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    selectedTeam == null
                        ? "No team selected"
                        : "Selected: ${selectedTeam!.number} - ${selectedTeam!.name}",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: teams.map((t) {
                      final isSelected = selectedTeam?.id == t.id;

                      return ChoiceChip(
                        label: Text("${t.number}"),
                        selected: isSelected,
                        selectedColor: Colors.green,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : null,
                        ),
                        onSelected: (_) {
                          setState(() {
                            selectedTeam = t;
                          });
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            // START SESSION
            ElevatedButton(
              onPressed: selectedTeam == null
                  ? null
                  : () async {
                      final id = await repo.createJudgeObservation(
                        competitionId: competitionId,
                        teamId: selectedTeam!.id,
                      );

                      final obs = await repo.getById(id);

                      setState(() {
                        active = obs;
                        startTime = DateTime.now();
                      });
                    },
              child: const Text("Start Observation"),
            ),
            Text(
              "Time: ${_elapsed()}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            if (active != null) ...[
              Text("Checkpoint: ${active!.checkpointCount}"),
              Text("Victims: ${active!.victimCount}"),
              Text("Penalties: ${active!.penaltyCount}"),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      final updated = active!;
                      final newObs = updated.copyWith(
                        checkpointCount: updated.checkpointCount + 1,
                      );

                      await repo.incrementCheckpoint(updated);
                      setState(() => active = newObs);
                    },
                    child: const Text("+ Checkpoint"),
                  ),

                  const SizedBox(width: 10),

                  ElevatedButton(
                    onPressed: () async {
                      final updated = active!;
                      final newObs = updated.copyWith(
                        checkpointCount: updated.checkpointCount - 1,
                      );

                      await repo.decrementCheckpoint(updated);
                      setState(() => active = newObs);
                    },
                    child: const Text("- Checkpoint"),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      final updated = active!;
                      final newObs = updated.copyWith(
                        victimCount: updated.victimCount + 1,
                      );

                      await repo.incrementVictim(updated);

                      setState(() => active = newObs);
                    },
                    child: const Text("+ Victim"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final updated = active!;
                      final newObs = updated.copyWith(
                        victimCount: updated.victimCount - 1,
                      );

                      await repo.decrementVictim(updated);

                      setState(() => active = newObs);
                    },
                    child: const Text("- Victim"),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () async {
                      final updated = active!;
                      final newObs = updated.copyWith(
                        penaltyCount: updated.penaltyCount + 1,
                      );

                      await repo.incrementPenalty(updated);

                      setState(() => active = newObs);
                    },
                    child: const Text("+ Penalty"),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () async {
                      final updated = active!;
                      final newObs = updated.copyWith(
                        penaltyCount: updated.penaltyCount - 1,
                      );

                      await repo.decrementPenalty(updated);

                      setState(() => active = newObs);
                    },
                    child: const Text("- Penalty"),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _elapsed() {
    if (startTime == null) return "00:00";

    final diff = DateTime.now().difference(startTime!);
    final minutes = diff.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = diff.inSeconds.remainder(60).toString().padLeft(2, '0');

    return "$minutes:$seconds";
  }
}

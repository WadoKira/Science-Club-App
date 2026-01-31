import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../data/models/vote.dart';

final resultsProvider = FutureProvider<List<VoteResult>>((ref) async {
  // Mock data - replace with actual API call
  await Future.delayed(const Duration(seconds: 1));
  return [
    const VoteResult(
      candidateId: '1',
      candidateName: 'John Doe',
      partyName: 'Democratic Party',
      voteCount: 1250,
    ),
    const VoteResult(
      candidateId: '2',
      candidateName: 'Jane Smith',
      partyName: 'Republican Party',
      voteCount: 980,
    ),
  ];
});

class ResultsScreen extends ConsumerWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resultsAsync = ref.watch(resultsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Election Results'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => ref.refresh(resultsProvider),
          ),
        ],
      ),
      body: resultsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('Error loading results: $error'),
        ),
        data: (results) {
          final totalVotes = results.fold<int>(0, (sum, result) => sum + result.voteCount);
          final sortedResults = List<VoteResult>.from(results)
            ..sort((a, b) => b.voteCount.compareTo(a.voteCount));

          return Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: Theme.of(context).primaryColor.withOpacity(0.1),
                child: Column(
                  children: [
                    Text(
                      'Total Votes Cast',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      totalVotes.toString(),
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: sortedResults.length,
                  itemBuilder: (context, index) {
                    final result = sortedResults[index];
                    final percentage = totalVotes > 0 
                        ? (result.voteCount / totalVotes * 100)
                        : 0.0;
                    final isWinner = index == 0;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 16),
                      elevation: isWinner ? 8 : 2,
                      child: Container(
                        decoration: isWinner
                            ? BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.amber,
                                  width: 2,
                                ),
                              )
                            : null,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  if (isWinner)
                                    const Icon(
                                      Icons.emoji_events,
                                      color: Colors.amber,
                                      size: 24,
                                    ),
                                  if (isWinner) const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      result.candidateName,
                                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                        fontWeight: isWinner ? FontWeight.bold : null,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '${percentage.toStringAsFixed(1)}%',
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Theme.of(context).primaryColor,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                result.partyName,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: LinearProgressIndicator(
                                      value: percentage / 100,
                                      backgroundColor: Colors.grey[300],
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        isWinner ? Colors.amber : Theme.of(context).primaryColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Text(
                                    '${result.voteCount} votes',
                                    style: Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
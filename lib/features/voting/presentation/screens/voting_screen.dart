import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../data/models/candidate.dart';

final candidatesProvider = FutureProvider<List<Candidate>>((ref) async {
  // Mock data - replace with actual API call
  await Future.delayed(const Duration(seconds: 1));
  return [
    const Candidate(
      id: '1',
      name: 'John Doe',
      partyId: '1',
      partyName: 'Democratic Party',
      description: 'Experienced leader with vision for change',
    ),
    const Candidate(
      id: '2',
      name: 'Jane Smith',
      partyId: '2',
      partyName: 'Republican Party',
      description: 'Conservative values and economic growth',
    ),
  ];
});

class VotingScreen extends ConsumerStatefulWidget {
  const VotingScreen({super.key});

  @override
  ConsumerState<VotingScreen> createState() => _VotingScreenState();
}

class _VotingScreenState extends ConsumerState<VotingScreen> {
  String? _selectedCandidateId;
  bool _isVoting = false;

  @override
  Widget build(BuildContext context) {
    final candidatesAsync = ref.watch(candidatesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cast Your Vote'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: candidatesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('Error loading candidates: $error'),
        ),
        data: (candidates) => Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: candidates.length,
                itemBuilder: (context, index) {
                  final candidate = candidates[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: RadioListTile<String>(
                      value: candidate.id,
                      groupValue: _selectedCandidateId,
                      onChanged: (value) {
                        setState(() => _selectedCandidateId = value);
                      },
                      title: Text(
                        candidate.name,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            candidate.partyName,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: Theme.of(context).primaryColor,
                            ),
                          ),
                          if (candidate.description != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(candidate.description!),
                            ),
                        ],
                      ),
                      contentPadding: const EdgeInsets.all(16),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selectedCandidateId != null && !_isVoting
                      ? _castVote
                      : null,
                  child: _isVoting
                      ? const CircularProgressIndicator()
                      : const Text('Cast Vote'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _castVote() async {
    if (_selectedCandidateId == null) return;

    setState(() => _isVoting = true);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      // Show success dialog with vote hash
      final voteHash = 'hash_${DateTime.now().millisecondsSinceEpoch}';
      
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('Vote Cast Successfully!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 64,
              ),
              const SizedBox(height: 16),
              const Text('Your vote has been recorded on the blockchain.'),
              const SizedBox(height: 16),
              Text(
                'Vote Hash: $voteHash',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                context.pop();
              },
              child: const Text('Done'),
            ),
          ],
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error casting vote: $e')),
      );
    } finally {
      setState(() => _isVoting = false);
    }
  }
}
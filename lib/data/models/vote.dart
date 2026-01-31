class Vote {
  final String id;
  final String voterId;
  final String candidateId;
  final String hash;
  final DateTime timestamp;
  
  const Vote({
    required this.id,
    required this.voterId,
    required this.candidateId,
    required this.hash,
    required this.timestamp,
  });
  
  factory Vote.fromJson(Map<String, dynamic> json) => Vote(
    id: json['id'],
    voterId: json['voterId'],
    candidateId: json['candidateId'],
    hash: json['hash'],
    timestamp: DateTime.parse(json['timestamp']),
  );
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'voterId': voterId,
    'candidateId': candidateId,
    'hash': hash,
    'timestamp': timestamp.toIso8601String(),
  };
}

class VoteResult {
  final String candidateId;
  final String candidateName;
  final String partyName;
  final int voteCount;
  
  const VoteResult({
    required this.candidateId,
    required this.candidateName,
    required this.partyName,
    required this.voteCount,
  });
  
  factory VoteResult.fromJson(Map<String, dynamic> json) => VoteResult(
    candidateId: json['candidateId'],
    candidateName: json['candidateName'],
    partyName: json['partyName'],
    voteCount: json['voteCount'],
  );
  
  Map<String, dynamic> toJson() => {
    'candidateId': candidateId,
    'candidateName': candidateName,
    'partyName': partyName,
    'voteCount': voteCount,
  };
}
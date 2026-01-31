// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vote.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Vote _$VoteFromJson(Map<String, dynamic> json) => Vote(
  id: json['id'] as String,
  voterId: json['voterId'] as String,
  candidateId: json['candidateId'] as String,
  hash: json['hash'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
);

Map<String, dynamic> _$VoteToJson(Vote instance) => <String, dynamic>{
  'id': instance.id,
  'voterId': instance.voterId,
  'candidateId': instance.candidateId,
  'hash': instance.hash,
  'timestamp': instance.timestamp.toIso8601String(),
};

VoteResult _$VoteResultFromJson(Map<String, dynamic> json) => VoteResult(
  candidateId: json['candidateId'] as String,
  candidateName: json['candidateName'] as String,
  partyName: json['partyName'] as String,
  voteCount: (json['voteCount'] as num).toInt(),
);

Map<String, dynamic> _$VoteResultToJson(VoteResult instance) =>
    <String, dynamic>{
      'candidateId': instance.candidateId,
      'candidateName': instance.candidateName,
      'partyName': instance.partyName,
      'voteCount': instance.voteCount,
    };

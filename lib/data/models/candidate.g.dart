// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'candidate.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Candidate _$CandidateFromJson(Map<String, dynamic> json) => Candidate(
  id: json['id'] as String,
  name: json['name'] as String,
  partyId: json['partyId'] as String,
  partyName: json['partyName'] as String,
  imageUrl: json['imageUrl'] as String?,
  description: json['description'] as String?,
);

Map<String, dynamic> _$CandidateToJson(Candidate instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'partyId': instance.partyId,
  'partyName': instance.partyName,
  'imageUrl': instance.imageUrl,
  'description': instance.description,
};

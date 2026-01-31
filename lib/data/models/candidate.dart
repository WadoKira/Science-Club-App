class Candidate {
  final String id;
  final String name;
  final String partyId;
  final String partyName;
  final String? imageUrl;
  final String? description;
  
  const Candidate({
    required this.id,
    required this.name,
    required this.partyId,
    required this.partyName,
    this.imageUrl,
    this.description,
  });
  
  factory Candidate.fromJson(Map<String, dynamic> json) => Candidate(
    id: json['id'],
    name: json['name'],
    partyId: json['partyId'],
    partyName: json['partyName'],
    imageUrl: json['imageUrl'],
    description: json['description'],
  );
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'partyId': partyId,
    'partyName': partyName,
    'imageUrl': imageUrl,
    'description': description,
  };
}
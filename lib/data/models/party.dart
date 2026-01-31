class Party {
  final String id;
  final String name;
  final String? symbol;
  final String? color;
  
  const Party({
    required this.id,
    required this.name,
    this.symbol,
    this.color,
  });
  
  factory Party.fromJson(Map<String, dynamic> json) => Party(
    id: json['id'],
    name: json['name'],
    symbol: json['symbol'],
    color: json['color'],
  );
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'symbol': symbol,
    'color': color,
  };
}
class Client {
  final String name;
  final String clientId;
  final String avatarUrl;

  Client({
    required this.name,
    required this.clientId,
    required this.avatarUrl,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      name: json['name'] ?? 'N/A',
      clientId: json['clientId'] ?? 'N/A',
      avatarUrl: json['avatarUrl'] ?? '',
    );
  }
}
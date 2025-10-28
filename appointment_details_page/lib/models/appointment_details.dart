class AppointmentDetails {
  final String id;
  final DateTime date;
  final int durationMinutes;
  final Client client;
  final Invoice invoice;

  AppointmentDetails({
    required this.id,
    required this.date,
    required this.durationMinutes,
    required this.client,
    required this.invoice,
  });

  factory AppointmentDetails.fromJson(Map<String, dynamic> json) {
    return AppointmentDetails(
      id: json['id'],
      date: DateTime.parse(json['date']),
      durationMinutes: json['duration_minutes'],
      client: Client.fromJson(json['client']),
      invoice: Invoice.fromJson(json['invoice']),
    );
  }
}

class Client {
  final String name;
  final String id;
  final String avatarUrl;

  Client({required this.name, required this.id, required this.avatarUrl});

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      name: json['name'],
      id: json['id'],
      avatarUrl: json['avatarUrl'],
    );
  }
}

class Invoice {
  final double amount;

  Invoice({required this.amount});

  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      amount: json['amount'].toDouble(),
    );
  }
}

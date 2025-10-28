import 'client.dart'; 

class Appointment {
  final String id;
  final String date;
  final String time;
  final Client client;
  final String invoiceAmount;

  Appointment({
    required this.id,
    required this.date,
    required this.time,
    required this.client,
    required this.invoiceAmount,
  });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'] ?? 'N/A',
      date: json['date'] ?? 'N/A',
      time: json['time'] ?? 'N/A',
      client: Client.fromJson(json['client'] ?? {}),
      invoiceAmount: json['invoiceAmount'] ?? 'N/A',
    );
  }
}
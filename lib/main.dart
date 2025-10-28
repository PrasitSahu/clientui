import 'package:flutter/material.dart';
import 'appointment_screen.dart'; // Import the screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Appointment Details',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Inter',
      ),
      // We pass a mock ID here to start the app
      home: const AppointmentScreen(appointmentId: '67890'),
    );
  }
}

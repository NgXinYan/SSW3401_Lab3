
import 'package:flutter/material.dart';

import '../data/flight_data.dart';
import '../widgets/flight_ticket_card.dart';
import 'ticket_detail_screen.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Bookings',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: flightData.length,
        itemBuilder: (context, index) {
          final flight = flightData[index];

          return Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TicketDetailScreen(
                      flight: flight,
                    ),
                  ),
                );
              },
              child: FlightTicketCard(
                flight: flight,
              ),
            ),
          );
        },
      ),
    );
  }
}


import 'package:flutter/material.dart';

class TicketDetailScreen extends StatelessWidget {
  final Map<String, String> flight;

  const TicketDetailScreen({
    super.key,
    required this.flight,
  });

  static const Color primaryColor = Color(0xFF5267DF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text(
          'Flight Ticket Details',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF5F6FA),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your flight',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Here are the details of your selected flight.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 22),

            // Ticket card
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Ticket header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: const BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              flight['airline'] ?? '',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              flight['flightCode'] ?? '',
                              style: const TextStyle(
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                        const Icon(
                          Icons.flight,
                          color: Colors.white,
                          size: 35,
                        ),
                      ],
                    ),
                  ),

                  // Departure and arrival information
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Expanded(
                          child: _airportInfo(
                            flight['departureTime'] ?? '',
                            flight['departureCode'] ?? '',
                            flight['departureCity'] ?? '',
                            CrossAxisAlignment.start,
                          ),
                        ),

                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                flight['duration'] ?? '',
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Icon(
                                Icons.flight,
                                color: primaryColor,
                                size: 26,
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Direct flight',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Expanded(
                          child: _airportInfo(
                            flight['arrivalTime'] ?? '',
                            flight['arrivalCode'] ?? '',
                            flight['arrivalCity'] ?? '',
                            CrossAxisAlignment.end,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Dashed divider and ticket cutouts
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final dashCount =
                            (constraints.maxWidth / 10).floor();

                            return Row(
                              children: List.generate(
                                dashCount,
                                    (index) => Expanded(
                                  child: Container(
                                    height: 1.5,
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 2,
                                    ),
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      Positioned(
                        left: -12,
                        child: CircleAvatar(
                          radius: 12,
                          backgroundColor: const Color(0xFFF5F6FA),
                        ),
                      ),
                      Positioned(
                        right: -12,
                        child: CircleAvatar(
                          radius: 12,
                          backgroundColor: const Color(0xFFF5F6FA),
                        ),
                      ),
                    ],
                  ),

                  // Ticket information
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _detailItem('DATE', flight['date'] ?? ''),
                        _detailItem('SEAT', flight['seat'] ?? ''),
                        _detailItem('GATE', flight['gate'] ?? ''),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Additional flight information
            const Text(
              'Flight Information',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            _informationRow(
              Icons.flight_takeoff,
              'Departure',
              '${flight['departureCity'] ?? ''} (${flight['departureCode'] ?? ''})',
            ),

            _informationRow(
              Icons.flight_land,
              'Arrival',
              '${flight['arrivalCity'] ?? ''} (${flight['arrivalCode'] ?? ''})',
            ),

            _informationRow(
              Icons.access_time,
              'Flight duration',
              flight['duration'] ?? '',
            ),

            _informationRow(
              Icons.confirmation_number_outlined,
              'Flight number',
              flight['flightCode'] ?? '',
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text(
                  'Back to My Bookings',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _airportInfo(
      String time,
      String code,
      String city,
      CrossAxisAlignment alignment,
      ) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          time,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          code,
          style: const TextStyle(
            color: primaryColor,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          city,
          textAlign: alignment == CrossAxisAlignment.end
              ? TextAlign.end
              : TextAlign.start,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _detailItem(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _informationRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 22),
          const SizedBox(width: 13),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

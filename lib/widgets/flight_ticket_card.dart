
import 'package:flutter/material.dart';

class FlightTicketCard extends StatelessWidget {
  final Map<String, String> flight;

  const FlightTicketCard({
    super.key,
    required this.flight,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double titleSize =
        constraints.maxWidth < 350 ? 16 : 18;

        return Card(
          elevation: 3,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              // Top section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                color: const Color(0xFF5267DF),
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
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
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
                      size: 30,
                    ),
                  ],
                ),
              ),

              // Flight information
              Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            flight['departureTime'] ?? '',
                            style: TextStyle(
                              fontSize: titleSize,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            flight['departureCode'] ?? '',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5267DF),
                            ),
                          ),
                          Text(
                            flight['departureCity'] ?? '',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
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
                          const SizedBox(height: 8),
                          const Icon(
                            Icons.flight,
                            color: Color(0xFF5267DF),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Direct Flight',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            flight['arrivalTime'] ?? '',
                            style: TextStyle(
                              fontSize: titleSize,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            flight['arrivalCode'] ?? '',
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5267DF),
                            ),
                          ),
                          Text(
                            flight['arrivalCity'] ?? '',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Dashed divider with ticket-style circles
              Stack(
                alignment: Alignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Row(
                      children: List.generate(
                        35,
                            (index) => Expanded(
                          child: Container(
                            height: 1,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 2,
                            ),
                            color: Colors.grey.shade400,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: -12,
                    child: CircleAvatar(
                      radius: 12,
                      backgroundColor: Colors.grey.shade100,
                    ),
                  ),
                  Positioned(
                    right: -12,
                    child: CircleAvatar(
                      radius: 12,
                      backgroundColor: Colors.grey.shade100,
                    ),
                  ),
                ],
              ),

              // Bottom section
              Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _ticketInfo('DATE', flight['date'] ?? ''),
                    _ticketInfo('SEAT', flight['seat'] ?? ''),
                    _ticketInfo('GATE', flight['gate'] ?? ''),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _ticketInfo(String title, String value) {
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
        const SizedBox(height: 5),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ],
    );
  }
}

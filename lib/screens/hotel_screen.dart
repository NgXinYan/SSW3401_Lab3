
import 'package:flutter/material.dart';

import '../data/hotel_data.dart';
import '../widgets/hotel_card.dart';
import 'hotel_detail_screen.dart';

class HotelScreen extends StatelessWidget {
  final String searchLocation;
  final int guests;
  final DateTime? checkInDate;
  final DateTime? checkOutDate;

  const HotelScreen({
    super.key,
    this.searchLocation = '',
    this.guests = 1,
    this.checkInDate,
    this.checkOutDate,
  });

  String formatDate(DateTime? date) {
    if (date == null) return 'Not selected';
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final filteredHotels = hotelData.where((hotel) {
      return hotel['location']!
          .toLowerCase()
          .contains(searchLocation.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text(
          'Explore Hotels',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFF5F6FA),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hotels in $searchLocation',
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              '$guests ${guests == 1 ? 'guest' : 'guests'}',
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 5),

            Text(
              'Check-in: ${formatDate(checkInDate)}',
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 5),

            Text(
              'Check-out: ${formatDate(checkOutDate)}',
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            const Text(
              'Recommended Hotels',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            if (filteredHotels.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.hotel_outlined,
                      size: 50,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'No hotels found',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'Try searching for Kuala Lumpur, Bali, Tokyo or Paris.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredHotels.length,
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 15,
                  mainAxisExtent: 245,
                ),
                itemBuilder: (context, index) {
                  final hotel = filteredHotels[index];

                  return HotelCard(
                    hotel: hotel,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HotelDetailScreen(
                            hotel: hotel,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

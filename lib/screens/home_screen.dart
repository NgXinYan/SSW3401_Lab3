
import 'package:flutter/material.dart';

import '../data/destination_data.dart';
import '../widgets/booking_option.dart';
import '../widgets/destination_card.dart';
import 'explore_screen.dart';
import 'bookings_screen.dart';
import 'profile_screen.dart';
import 'destination_detail_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final TextEditingController searchController =
  TextEditingController();

  String searchQuery = '';

  final List<Widget> screens = [
    const SizedBox(),
    const ExploreScreen(),
    const BookingsScreen(),
    const ProfileScreen(),
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredDestinations = destinations.where((destination) {
      final name = destination['name']!.toLowerCase();
      final country = destination['country']!.toLowerCase();

      return name.contains(searchQuery) ||
          country.contains(searchQuery);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      body: currentIndex == 0
          ? _buildHome(filteredDestinations)
          : screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF5267DF),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHome(List<Map<String, String>> filteredDestinations) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TripMate',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5267DF),
                      ),
                    ),
                    Text(
                      'Explore the world with us',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                CircleAvatar(
                  backgroundColor: const Color(0xFFE2E6FF),
                  child: IconButton(
                    icon: const Icon(
                      Icons.person,
                      color: Color(0xFF5267DF),
                    ),
                    onPressed: () {
                      setState(() {
                        currentIndex = 3;
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Welcome
            const Text(
              'Where do you want to go?',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Find your next adventure and start exploring.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 22),

            // Search
            TextField(
              controller: searchController,
              onChanged: (value) {
                setState(() {
                  searchQuery = value.toLowerCase().trim();
                });
              },
              decoration: InputDecoration(
                hintText: 'Search destinations...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    searchController.clear();
                    setState(() {
                      searchQuery = '';
                    });
                  },
                )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Booking options
            const Text(
              'Plan your trip',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),


            Row(
              children: [
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(15),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SearchScreen(
                            initialTab: 0,
                          ),
                        ),
                      );
                    },
                    child: const BookingOption(
                      icon: Icons.flight,
                      title: 'Flights',
                      color: Colors.blue,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(15),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SearchScreen(
                            initialTab: 1,
                          ),
                        ),
                      );
                    },
                    child: const BookingOption(
                      icon: Icons.hotel,
                      title: 'Hotels',
                      color: Colors.orange,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Destinations
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Popular destinations',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      currentIndex = 1;
                    });
                  },
                  child: const Text('See all'),
                ),
              ],
            ),

            const SizedBox(height: 10),

            if (filteredDestinations.isEmpty)
              const Padding(
                padding: EdgeInsets.all(20),
                child: Center(
                  child: Text('No destinations found.'),
                ),
              )
            else
              SizedBox(
                height: 210,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: filteredDestinations.length,
                  itemBuilder: (context, index) {
                    final destination =
                    filteredDestinations[index];

                    return DestinationCard(
                      name: destination['name']!,
                      country: destination['country']!,
                      image: destination['image']!,
                      onTap: (){
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => DestinationDetailScreen(destination: destination,),),
                        );
                      },
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

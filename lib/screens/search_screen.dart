
import 'package:flutter/material.dart';
import '../widgets/app_ticket_tabs.dart';
import '../widgets/app_text_icon.dart';
import 'hotel_screen.dart';

class SearchScreen extends StatefulWidget {
  final int initialTab;

  const SearchScreen({
    super.key,
    this.initialTab = 0,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  int selectedTab = 0;

  final TextEditingController departureController =
  TextEditingController(text: 'Kuala Lumpur');

  final TextEditingController destinationController =
  TextEditingController();

  final TextEditingController hotelLocationController =
  TextEditingController();

  DateTime? flightDate;
  DateTime? checkInDate;
  DateTime? checkOutDate;

  int passengers = 1;
  int guests = 1;

  final Color primaryColor = const Color(0xFF5267DF);

  @override
  void initState() {
    super.initState();
    selectedTab = widget.initialTab;
  }

  @override
  void dispose() {
    departureController.dispose();
    destinationController.dispose();
    hotelLocationController.dispose();
    super.dispose();
  }

  String formatDate(DateTime? date) {
    if (date == null) return 'Select date';

    return '${date.day}/${date.month}/${date.year}';
  }

  Future<DateTime?> chooseDate(DateTime? initialDate) async {
    return showDatePicker(
      context: context,
      initialDate: initialDate ??
          DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 730)),
    );
  }

  Future<void> selectFlightDate() async {
    final picked = await chooseDate(flightDate);

    if (picked != null) {
      setState(() {
        flightDate = picked;
      });
    }
  }

  Future<void> selectCheckInDate() async {
    final picked = await chooseDate(checkInDate);

    if (picked != null) {
      setState(() {
        checkInDate = picked;

        if (checkOutDate != null &&
            !checkOutDate!.isAfter(picked)) {
          checkOutDate = null;
        }
      });
    }
  }

  Future<void> selectCheckOutDate() async {
    if (checkInDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select your check-in date first.'),
        ),
      );
      return;
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: checkInDate!.add(const Duration(days: 1)),
      firstDate: checkInDate!.add(const Duration(days: 1)),
      lastDate: DateTime.now().add(const Duration(days: 730)),
    );

    if (picked != null) {
      setState(() {
        checkOutDate = picked;
      });
    }
  }

  Widget buildInputField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: primaryColor),
            filled: true,
            fillColor: Colors.grey.shade50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildDateField({
    required String label,
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 10),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 16,
            ),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
            ),
            child: AppTextIcon(
              icon: icon,
              text: value,
            ),
          ),
        ),
      ],
    );
  }

  Widget buildCounter({
    required String label,
    required int value,
    required VoidCallback onDecrease,
    required VoidCallback onIncrease,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 15),
            ),
          ),
          IconButton(
            onPressed: onDecrease,
            icon: const Icon(Icons.remove_circle_outline),
            color: primaryColor,
          ),
          Text(
            '$value',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          IconButton(
            onPressed: onIncrease,
            icon: const Icon(Icons.add_circle_outline),
            color: primaryColor,
          ),
        ],
      ),
    );
  }

  void searchFlights() {
    if (departureController.text.trim().isEmpty ||
        destinationController.text.trim().isEmpty ||
        flightDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter your departure, destination and travel date.',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Flight search ready: ${departureController.text} to ${destinationController.text}.',
        ),
      ),
    );
  }



  void searchHotels() {
    if (hotelLocationController.text.trim().isEmpty ||
        checkInDate == null ||
        checkOutDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter a destination and select both hotel dates.',
          ),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HotelScreen(
          searchLocation: hotelLocationController.text.trim(),
          guests: guests,
          checkInDate: checkInDate,
          checkOutDate: checkOutDate,
        ),
      ),
    );
  }



  Widget buildFlightForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildInputField(
          label: 'From',
          hint: 'Enter departure city',
          icon: Icons.flight_takeoff,
          controller: departureController,
        ),

        const SizedBox(height: 20),

        buildInputField(
          label: 'To',
          hint: 'Enter destination city',
          icon: Icons.flight_land,
          controller: destinationController,
        ),

        const SizedBox(height: 20),

        buildDateField(
          label: 'Departure Date',
          value: formatDate(flightDate),
          icon: Icons.calendar_month,
          onTap: selectFlightDate,
        ),

        const SizedBox(height: 20),

        const Text(
          'Passengers',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),

        const SizedBox(height: 10),

        buildCounter(
          label: 'Number of passengers',
          value: passengers,
          onDecrease: () {
            setState(() {
              if (passengers > 1) passengers--;
            });
          },
          onIncrease: () {
            setState(() {
              if (passengers < 9) passengers++;
            });
          },
        ),

        const SizedBox(height: 30),

        buildSearchButton(
          title: 'Search Flights',
          icon: Icons.flight,
          onPressed: searchFlights,
        ),
      ],
    );
  }

  Widget buildHotelForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        buildInputField(
          label: 'Destination',
          hint: 'Where do you want to stay?',
          icon: Icons.location_on_outlined,
          controller: hotelLocationController,
        ),

        const SizedBox(height: 20),

        buildDateField(
          label: 'Check-in',
          value: formatDate(checkInDate),
          icon: Icons.calendar_today,
          onTap: selectCheckInDate,
        ),

        const SizedBox(height: 20),

        buildDateField(
          label: 'Check-out',
          value: formatDate(checkOutDate),
          icon: Icons.calendar_month,
          onTap: selectCheckOutDate,
        ),

        const SizedBox(height: 20),

        const Text(
          'Guests',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),

        const SizedBox(height: 10),

        buildCounter(
          label: 'Number of guests',
          value: guests,
          onDecrease: () {
            setState(() {
              if (guests > 1) guests--;
            });
          },
          onIncrease: () {
            setState(() {
              if (guests < 9) guests++;
            });
          },
        ),

        const SizedBox(height: 30),

        buildSearchButton(
          title: 'Search Hotels',
          icon: Icons.hotel,
          onPressed: searchHotels,
        ),
      ],
    );
  }

  Widget buildSearchButton({
    required String title,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text(
          'Search',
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
              'Find your next trip',
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Search for flights and comfortable stays.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 25),

            AppTicketTabs(
              selectedIndex: selectedTab,
              onTap: (index) {
                setState(() {
                  selectedTab = index;
                });
              },
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: selectedTab == 0
                  ? buildFlightForm()
                  : buildHotelForm(),
            ),
          ],
        ),
      ),
    );
  }
}

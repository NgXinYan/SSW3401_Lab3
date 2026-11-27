import 'package:flutter/material.dart';

class AppTicketTabs extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const AppTicketTabs({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          _buildTab(Icons.flight, 'Flights', 0),
          _buildTab(Icons.hotel, 'Hotels', 1),
        ],
      ),
    );
  }

  Widget _buildTab(IconData icon, String title, int index) {
    final bool isSelected = selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 13),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isSelected
                    ? const Color(0xFF5267DF)
                    : Colors.grey,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isSelected
                      ? const Color(0xFF5267DF)
                      : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
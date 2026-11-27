import 'package:flutter/material.dart';

class BookingOption extends StatelessWidget{
  final IconData icon;
  final String title;
  final Color color;

  const BookingOption({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
});

  @override
  Widget build(BuildContext context){
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 30,
            color: color,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          )
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

class AppbarInfo extends StatelessWidget {
  const AppbarInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Good Morning 👋',
          style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 3.0),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Mahmoud 3zab',
              style: TextStyle(fontSize: 19.0, color: Colors.grey),
            ),
            CircleAvatar(
              radius: 30.0,
              backgroundImage: AssetImage('assets/images/azab.jpeg'),
            ),
          ],
        ),
      ],
    );
  }
}

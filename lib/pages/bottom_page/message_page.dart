
import 'package:flutter/material.dart';

class MessagePage extends StatelessWidget {
  const MessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Messages',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView(
        children: const [
          ListTile(
            leading: CircleAvatar(
              child: Icon(Icons.support_agent),
            ),
            title: Text(
              'DriveEasy Support',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Thank you for choosing DriveEasy!'),
            trailing: Text('10:30 AM'),
          ),

          Divider(),

          ListTile(
            leading: CircleAvatar(
              child: Icon(Icons.car_rental),
            ),
            title: Text(
              'Booking Confirmation',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Your car booking has been confirmed.'),
            trailing: Text('Yesterday'),
          ),

          Divider(),

          ListTile(
            leading: CircleAvatar(
              child: Icon(Icons.notifications),
            ),
            title: Text(
              'Special Offer',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Get special discounts on your next booking.'),
            trailing: Text('2 days ago'),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class BookingPage extends StatefulWidget {
  const BookingPage({super.key});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  bool isUpcoming = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(15),
              child: Text(
                'My Bookings',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ),

            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                padding: const EdgeInsets.all(16),
                color: Colors.white,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'My Bookings',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Upcoming and Past tabs
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isUpcoming = true;
                              });
                            },
                            child: tabButton('Upcoming', isUpcoming),
                          ),
                        ),

                        const SizedBox(width: 5),

                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                isUpcoming = false;
                              });
                            },
                            child: tabButton('Past', !isUpcoming),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Booking card
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),

                      child: Column(
                        children: [
                          Row(
                            children: [
                              // Car image
                              Image.asset(
                                'assets/images/car.png',
                                width: 90,
                                height: 65,
                                fit: BoxFit.contain,
                                errorBuilder: (context, error, stackTrace) {
                                  return const SizedBox(
                                    width: 90,
                                    height: 65,
                                    child: Icon(
                                      Icons.directions_car,
                                      size: 55,
                                      color: Color(0xFF34495E),
                                    ),
                                  );
                                },
                              ),

                              const SizedBox(width: 10),

                              // Car details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Toyota Corolla',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 7),

                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFDDF2F5),
                                        borderRadius: BorderRadius.circular(5),
                                      ),
                                      child: const Text(
                                        'Economy',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Color(0xFF00527A),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 15),

                          // Date
                          Row(
                            children: const [
                              Icon(
                                Icons.calendar_month_outlined,
                                size: 13,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 7),
                              Text(
                                '12 Oct 2026 - 15 Oct 2026',
                                style: TextStyle(fontSize: 10),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          // Location
                          Row(
                            children: const [
                              Icon(
                                Icons.location_on_outlined,
                                size: 13,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 7),
                              Text(
                                'Kathmandu → Pokhara',
                                style: TextStyle(fontSize: 10),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // Status
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFDDF5E9),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Text(
                                '✓  Confirmed',
                                style: TextStyle(
                                  color: Color(0xFF269B70),
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          // View details
                          SizedBox(
                            width: double.infinity,
                            height: 32,
                            child: OutlinedButton(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text('Booking Details'),
                                      content: const Text(
                                        'Car: Toyota Corolla\n'
                                        'Category: Economy\n'
                                        'Date: 12 Oct - 15 Oct\n'
                                        'Location: Kathmandu to Pokhara\n'
                                        'Status: Confirmed',
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child: const Text('Close'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFF00527A),
                                side: BorderSide(color: Colors.grey.shade300),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              child: const Text(
                                'View Details',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget tabButton(String title, bool selected) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF00527A) : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: selected ? Colors.white : Colors.black,
        ),
      ),
    );
  }
}

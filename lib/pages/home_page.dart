import 'dart:math' as math;

import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  static const _navLabels = ['Home', 'Booking', 'Message', 'Profile'];
  static const _navIcons = [
    Icons.home_filled,
    Icons.event_available_outlined,
    Icons.chat_bubble_outline,
    Icons.person,
  ];

  int _selectedTab = 0;

  void _selectTab(int index) {
    setState(() {
      _selectedTab = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(10, 4, 10, 5),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Homepage',
                  style: TextStyle(color: Color(0xFFB7B7B7), fontSize: 14),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 4, 10, 16),
                child: Container(
                  color: Colors.white,
                  child: Column(
                    children: [
                      _buildHeader(),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              _buildHero(),
                              const SizedBox(height: 21),
                              _buildSearchField(),
                              const SizedBox(height: 22),
                              _buildPopularCarsHeader(),
                              const SizedBox(height: 12),
                              _buildCarCards(),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                      ),
                      _buildBottomNavigation(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 52,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Row(
          children: [
            const SizedBox(
              width: 40,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Icon(Icons.menu, size: 20),
              ),
            ),
            const Expanded(
              child: Center(
                child: Text(
                  'DriveEasy',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            SizedBox(
              width: 40,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Icon(Icons.notifications_none_outlined, size: 23),
                  Positioned(
                    top: 13,
                    right: 7,
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFF3737),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHero() {
    return Container(
      height: 234,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(13)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/splash_car.jpg',
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [Color(0x88000000), Color(0x00000000)],
                stops: [0, 0.8],
              ),
            ),
          ),
          Positioned(
            top: 19,
            left: 11,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Drive Your\nDream Car',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Rent a car easily\nand hit the road!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 13),
                SizedBox(
                  width: 106,
                  height: 30,
                  child: ElevatedButton(
                    onPressed: () => _selectTab(1),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: const Text(
                      'Book Now',
                      style: TextStyle(
                        fontSize: 11,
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
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 39,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF5F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, size: 17),
          const SizedBox(width: 6),
          Expanded(
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search cars.....',
                hintStyle: TextStyle(
                  color: Colors.black,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
              style: const TextStyle(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularCarsHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const Text(
            'Popular Cars',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          const Text(
            'See All',
            style: TextStyle(
              color: Color(0xFF1565C0),
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Icon(Icons.chevron_right, size: 20),
        ],
      ),
    );
  }

  Widget _buildCarCards() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = math.min(130.0, (constraints.maxWidth - 24) / 2);
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _CarCard(
              width: cardWidth,
              imagePath: 'assets/images/car_toyota_corolla.png',
              name: 'Toyota Corolla',
              price: '\$40/day',
            ),
            _CarCard(
              width: cardWidth,
              imagePath: 'assets/images/car_bmw_3_series.png',
              name: 'BMW 3 Series',
              price: '\$70/day',
            ),
          ],
        );
      },
    );
  }

  Widget _buildBottomNavigation() {
    return SizedBox(
      height: 76,
      child: Row(
        children: List.generate(_navLabels.length, (index) {
          final selected = _selectedTab == index;
          return Expanded(
            child: InkWell(
              onTap: () => _selectTab(index),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(_navIcons[index], size: 25, color: Colors.black),
                  const SizedBox(height: 4),
                  Text(
                    _navLabels[index],
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 10,
                      fontWeight: selected ? FontWeight.bold : FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _CarCard extends StatelessWidget {
  const _CarCard({
    required this.width,
    required this.imagePath,
    required this.name,
    required this.price,
  });

  final double width;
  final String imagePath;
  final String name;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 152,
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 7),
      decoration: BoxDecoration(
        color: const Color(0xFFEDF4F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: width - 16,
            height: 70,
            child: Image.asset(imagePath, fit: BoxFit.contain),
          ),
          const SizedBox(height: 4),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 3),
          Text(
            price,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 3),
          const Row(
            children: [
              Icon(Icons.star, color: Color(0xFFFFC928), size: 14),
              SizedBox(width: 3),
              Text(
                '4.8',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

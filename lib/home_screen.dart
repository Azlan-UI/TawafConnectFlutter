import 'package:flutter/material.dart';
import 'hajj_mainpage.dart';
import 'umrah_mainpage.dart';   // Correct import

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final screenHeight = mq.size.height;
    final screenWidth = mq.size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // ------------------------------------------------------
              // FULL SCREEN IMAGE
              // ------------------------------------------------------
              SizedBox(
                height: screenHeight,
                width: double.infinity,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        'assets/banner.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),

                    Positioned.fill(
                      child: Container(
                        color: Colors.black.withOpacity(0.25),
                      ),
                    ),

                    Positioned(
                      top: 16,
                      left: 16,
                      child: Icon(
                        Icons.holiday_village,
                        size: 42,
                        color: Colors.white,
                      ),
                    ),

                    Positioned.fill(
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'TawafConnect',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: screenWidth * 0.10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.3,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.45),
                                    offset: Offset(0, 3),
                                    blurRadius: 8,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Your Trusted Hajj & Umrah Companion',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 22),

              // ------------------------------------------------------
              // CARDS (UMRAH CARD IS CLICKABLE)
              // ------------------------------------------------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [

                    // ⭐ CLICKABLE UMRAH CARD → UmrahMainPage
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const UmrahMainPage()),
                        );
                      },
                      child: _serviceCard(
                        icon: Icons.mosque_outlined,
                        title: 'Umrah Packages',
                        subtitle:
                        'Flexible Umrah packages for all budgets and durations.',
                        color: Color(0xFF0B6A45),
                      ),
                    ),

                    SizedBox(height: 14),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HajjMainPage()),
              );
            },
           child:      _serviceCard(
                      icon: Icons.card_travel_outlined,
                      title: 'Hajj Packages',
                      subtitle:
                      'Complete all-inclusive Hajj packages with guide & transport.',
                      color: Color(0xFF006A4E),
                    ),
          ),
                    SizedBox(height: 22),

                    Text(
                      'Featured Services',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade900,
                      ),
                    ),

                    SizedBox(height: 12),

                    _featureTile('Route Optimization', 'Optimized walking and travel routes'),
                    _featureTile('Real-time Tracking', 'Track pilgrim groups and vehicles'),
                    _featureTile('Ritual Guide', 'Step-by-step ritual instructions'),

                    SizedBox(height: 30),
                  ],
                ),
              ),

              // ------------------------------------------------------
              // FOOTER
              // ------------------------------------------------------
              Container(
                width: double.infinity,
                color: Colors.grey.shade100,
                padding: EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Contact Us',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade900,
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.phone, size: 18),
                        SizedBox(width: 8),
                        Text(
                          '+92 51 2250614-5',
                          style: TextStyle(color: Colors.grey.shade800),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.email, size: 18),
                        SizedBox(width: 8),
                        Text(
                          'info@dasp.org.pk',
                          style: TextStyle(color: Colors.grey.shade800),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Text(
                      '© ${DateTime.now().year} TawafConnect. All rights reserved.',
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                    ),
                    SizedBox(height: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ------------------- SERVICE CARD -------------------
  Widget _serviceCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Material(
      elevation: 6,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 32, color: color),
            ),
            SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold)),
                  SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade700,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey.shade700),
          ],
        ),
      ),
    );
  }

  // ------------------- FEATURE TILE -------------------
  Widget _featureTile(String title, String subtitle) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            height: 44,
            width: 44,
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.check_circle_outline,
                color: Color(0xFF006A4E)),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text(subtitle, style: TextStyle(color: Colors.grey.shade700)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'home_screen.dart';

// IMPORT UMRah PAGES
import 'umrah_packages_page.dart';
import 'umrah_hotels_page.dart';
import 'umrah_route_page.dart';
import 'umrah_ritual_page.dart';
import 'umrah_notifications_page.dart';
import 'umrah_bookings_page.dart';

class UmrahMainPage extends StatelessWidget {
  const UmrahMainPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final screenHeight = mq.size.height;
    final screenWidth = mq.size.width;
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6AF),

      // ---------------- APP BAR ----------------
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        leadingWidth: 100,
        leading: Row(
          children: [
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: Color(0xFF0B6A45)),
                onPressed: () => Scaffold.of(context).openDrawer(),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Color(0xFF0B6A45)),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                );
              },
            ),
          ],
        ),
      ),

      // ---------------- DRAWER ----------------
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF0B6A45)),
              child: Text(
                'Umrah Menu',
                style: TextStyle(
                  color: const Color(0xFFFDF6AF),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            buildDrawerItem(
              context,
              icon: Icons.card_travel,
              title: 'Packages',
              page: const UmrahPackagesPage(),
            ),

            buildDrawerItem(
              context,
              icon: Icons.hotel,
              title: 'Hotels',
              page: const UmrahHotelsPage(),
            ),

            buildDrawerItem(
              context,
              icon: Icons.map,
              title: 'Route Planner',
              page: const UmrahRoutePage(),
            ),

            buildDrawerItem(
              context,
              icon: Icons.menu_book,
              title: 'Ritual Guide',
              page: const UmrahRitualPage(),
            ),

            buildDrawerItem(
              context,
              icon: Icons.notifications,
              title: 'Notifications',
              page: const UmrahNotificationsPage(),
            ),

            buildDrawerItem(
              context,
              icon: Icons.book_online,
              title: 'My Bookings',
              page: const UmrahBookingsPage(),
            ),
          ],
        ),
      ),

      // ---------------- BODY ----------------
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // FULL IMAGE SECTION
              SizedBox(
                height: screenHeight,
                width: double.infinity,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        'assets/umrahmain.jpg',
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
                      child: const Icon(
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
                              'Umrah Packages',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: screenWidth * 0.10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.3,
                                shadows: [
                                  Shadow(
                                    color: Colors.black.withOpacity(0.45),
                                    offset: const Offset(0, 3),
                                    blurRadius: 8,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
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

              const SizedBox(height: 22),

              const Text(
                "Available Packages",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                ),
              ),

              const SizedBox(height: 18),

              // PACKAGE GRID
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: packageList.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 2.6,
                  ),
                  itemBuilder: (context, index) {
                    return buildPackageCard(
                      context,
                      packageList[index],
                    );
                  },
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- DRAWER ITEM BUILDER ----------------
  static Widget buildDrawerItem(
      BuildContext context, {
        required IconData icon,
        required String title,
        required Widget page,
      }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
    );
  }

  // ---------------- PACKAGE CARD ----------------
  Widget buildPackageCard(BuildContext context, String title) {
    return Material(
      elevation: 6,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  height: 40,
                  width: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B6A45).withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.all_inclusive,
                    color: Color(0xFF0B6A45),
                    size: 26,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 2,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            SizedBox(
              height: 34,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0B6A45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const UmrahPackagesPage(),
                    ),
                  );
                },
                child: const Text(
                  "More Details",
                  style: TextStyle(fontSize: 13, color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ---------------- PACKAGE LIST ----------------
final List<String> packageList = [
  "12-14 DAYS UMRAH PACKAGE 4",
  "17-19 DAYS UMRAH PACKAGE 3",
  "22-25 DAYS UMRAH PACKAGE 2",
  "12-14 DAYS UMRAH PACKAGE 1",
  "12-14 DAYS UMRAH PACKAGE 4-C",
  "12-40 DAYS UMRAH PACKAGE 2-C",
];

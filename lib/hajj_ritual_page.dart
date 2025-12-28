import 'package:flutter/material.dart';

class HajjRitualPage extends StatelessWidget {
  const HajjRitualPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> rituals = [
      {
        "title": "Ihram",
        "description": "The sacred state which pilgrims must enter before performing Hajj. Pilgrims wear simple white clothing and abstain from certain actions.",
        "icon": Icons.account_circle,
      },
      {
        "title": "Tawaf",
        "description": "Circumambulating the Kaaba seven times in a counter-clockwise direction, starting from the Black Stone.",
        "icon": Icons.repeat,
      },
      {
        "title": "Sa'i",
        "description": "Walking seven times between the hills of Safa and Marwah to commemorate Hajar's search for water.",
        "icon": Icons.directions_walk,
      },
      {
        "title": "Standing at Arafat",
        "description": "Pilgrims gather at the plain of Arafat to pray, reflect, and seek forgiveness from Allah.",
        "icon": Icons.location_on,
      },
      {
        "title": "Muzdalifah",
        "description": "Pilgrims spend the night at Muzdalifah after leaving Arafat, collecting pebbles for the stoning ritual.",
        "icon": Icons.hotel,
      },
      {
        "title": "Stoning of the Devil",
        "description": "Pilgrims throw pebbles at the three pillars in Mina, symbolizing rejecting evil and temptation.",
        "icon": Icons.emoji_objects,
      },
      {
        "title": "Eid Sacrifice",
        "description": "Pilgrims perform the Qurbani (sacrifice) to commemorate Prophet Ibrahim's obedience to Allah.",
        "icon": Icons.pets,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFD7E9B9), // light mustard
      appBar: AppBar(
        title: const Text("Ritual Guide"),
        backgroundColor:  Colors.green.shade700, // light green
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView.builder(
          itemCount: rituals.length,
          itemBuilder: (context, index) {
            final ritual = rituals[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              elevation: 5,
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  backgroundColor: const Color(0xFF8CBF26),
                  child: Icon(
                    ritual["icon"],
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  ritual["title"]!,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                onTap: () {
                  // Show ritual description in a bottom sheet
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.white,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    builder: (context) {
                      return Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ritual["title"]!,
                              style: const TextStyle(
                                  fontSize: 22, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              ritual["description"]!,
                              style: const TextStyle(
                                  fontSize: 16, color: Colors.black87),
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF8CBF26),
                                  padding: const EdgeInsets.symmetric(vertical: 14),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: () => Navigator.pop(context),
                                child: const Text("Close"),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

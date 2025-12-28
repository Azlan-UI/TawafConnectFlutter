import 'package:flutter/material.dart';

class UmrahRitualPage extends StatefulWidget {
  const UmrahRitualPage({super.key});

  @override
  State<UmrahRitualPage> createState() => _UmrahRitualPageState();
}

class _UmrahRitualPageState extends State<UmrahRitualPage> {
  // Track which ritual is expanded
  final Map<int, bool> expanded = {};

  final List<Map<String, String>> rituals = [
    {
      "title": "Ihram",
      "short": "Prepare yourself and wear the special Ihram clothing.",
      "details": "Men wear two white cloths, and women wear simple clothing. Make intention (Niyyah) for Umrah before crossing Miqat.",
      "icon": "🕋",
    },
    {
      "title": "Tawaf",
      "short": "Circumambulate the Kaaba seven times.",
      "details": "Start from the Black Stone and move in a counter-clockwise direction. Men may perform Raml (brisk walk) in first three rounds.",
      "icon": "🔄",
    },
    {
      "title": "Sa’i",
      "short": "Walk seven times between Safa and Marwah.",
      "details": "Begin at Safa, walk to Marwah and back, completing seven trips. Recite prayers during the walk.",
      "icon": "🚶‍♂️",
    },
    {
      "title": "Halq / Qasr",
      "short": "Men shave head or cut hair; women trim hair.",
      "details": "This symbolizes completion of Umrah. It is recommended to distribute hair to charity if possible.",
      "icon": "✂️",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6AF),
      appBar: AppBar(
        title: const Text("Ritual Guide"),
        backgroundColor: Colors.green.shade700,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              "Step-by-Step Umrah Rituals",
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Ritual Cards
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: rituals.length,
              itemBuilder: (context, index) {
                final ritual = rituals[index];
                final isExpanded = expanded[index] ?? false;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      expanded[index] = !isExpanded;
                    });
                  },
                  child: Card(
                    elevation: 5,
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor:
                                Colors.green.shade100,
                                child: Text(
                                  ritual["icon"]!,
                                  style: const TextStyle(fontSize: 24),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  ritual["title"]!,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Icon(
                                isExpanded
                                    ? Icons.expand_less
                                    : Icons.expand_more,
                                color: Colors.green.shade700,
                              )
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            ritual["short"]!,
                            style: const TextStyle(color: Colors.black54),
                          ),
                          if (isExpanded) ...[
                            const SizedBox(height: 12),
                            Text(
                              ritual["details"]!,
                              style: const TextStyle(color: Colors.black87),
                            ),
                          ]
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

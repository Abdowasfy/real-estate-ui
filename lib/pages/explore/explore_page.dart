import 'package:flutter/material.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  static const gold = Color(0xFFC9A26B);
  static const navy = Color(0xFF0F1B3D);
  static const background = Color(0xFFFFF9F3);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Explore',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),
              const Text(
                'Find your perfect place around the world',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 20),

              // Search
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: navy),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Search cities or locations...',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                    Icon(Icons.tune, color: gold),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Featured
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Stack(
                  children: [
                    Image.network(
                      'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=800',
                      height: 190,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      height: 190,
                      color: Colors.black.withOpacity(0.35),
                    ),
                    const Positioned(
                      left: 20,
                      bottom: 20,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dubai, UAE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Discover Luxury Living',
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),
              title('Popular Cities'),
              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: city('Cairo', 'photo-1572252009286-268acec5ca0a'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: city('London', 'photo-1513635269975-59663e0ac1ad'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: city('Paris', 'photo-1502602898657-3e91760cbb34'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: city('Istanbul', 'photo-1524231757912-21f4fe3a7200'),
                  ),
                ],
              ),

              const SizedBox(height: 25),
              title('Recommended Locations'),
              const SizedBox(height: 15),

              location(
                'New Cairo',
                'Modern living, great location',
                'photo-1600607687939-ce8a6c25118c',
              ),
              const SizedBox(height: 12),
              location(
                '6th of October',
                'A better tomorrow',
                'photo-1600566753086-00f18fb6b3ea',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget title(String text) => Text(
    text,
    style: const TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.bold,
      color: navy,
    ),
  );

  Widget city(String name, String image) => ClipRRect(
    borderRadius: BorderRadius.circular(15),
    child: Stack(
      children: [
        Image.network(
          'https://images.unsplash.com/$image?w=500',
          height: 120,
          width: double.infinity,
          fit: BoxFit.cover,
        ),
        Container(height: 120, color: Colors.black.withOpacity(0.3)),
        Positioned(
          bottom: 10,
          left: 10,
          child: Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ],
    ),
  );

  Widget location(String name, String desc, String image) => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
          child: Image.network(
            'https://images.unsplash.com/$image?w=600',
            height: 140,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: navy,
                ),
              ),
              const SizedBox(height: 5),
              Text(desc, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ],
    ),
  );
}

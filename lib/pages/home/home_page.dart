import 'package:flutter/material.dart';
import 'package:real_estate_ui/pages/home/widgets/appbar_info.dart';
import 'package:real_estate_ui/pages/home/widgets/custom_search_bar.dart';
import 'package:real_estate_ui/pages/home/widgets/property_card.dart';
import 'package:real_estate_ui/pages/home/widgets/property_categories.dart';
import 'package:real_estate_ui/pages/home/widgets/property_data.dart';
import 'package:real_estate_ui/pages/home_details/home_details.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF9F3),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 5.0),
                const AppbarInfo(),
                const SizedBox(height: 20.0),
                const CustomSearchBar(),
                const SizedBox(height: 20.0),
                PropertyCategories(),
                const SizedBox(height: 20.0),
                Text(
                  'Popular Properties',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: properties.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 15,
                    childAspectRatio: 0.72,
                  ),
                  itemBuilder: (context, index) {
                    final property = properties[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (context) => HomeDetails(),
                        ));
                      },
                      child: PropertyCard(
                        image: property['image'],
                        name: property['name'],
                        location: property['location'],
                        price: property['price'],
                        bedrooms: property['bedrooms'],
                        bathrooms: property['bathrooms'],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

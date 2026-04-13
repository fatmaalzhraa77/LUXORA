import 'package:flutter/material.dart';
import '../../widgets/app_background.dart';
<<<<<<< HEAD

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBackground(
      child: const Center(
        child: Text(
          "Explore Screen",
          style: TextStyle(fontSize: 24),
=======
import 'details_screen.dart';
import 'favorites.dart';

class ExploreScreen extends StatefulWidget {
  final bool showBackButton; // 🔥 جديد

  const ExploreScreen({super.key, this.showBackButton = false});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    /// 🔵 Dummy Data
    final luxorPlaces = [
      Place(
        title: "Luxor Temple",
        subtitle: "City of Luxor",
        image: "assets/images/luxor1.jpg",
        lat: 25.6996,
        lng: 32.6396,
      ),
      Place(
        title: "Temple of Hatshepsut",
        subtitle: "Deir el-Bahari",
        image: "assets/images/luxor2.jpg",
        lat: 25.7382,
        lng: 32.6066,
      ),
    ];

    final aswanPlaces = [
      Place(
        title: "Kalabsha Temple",
        subtitle: "West bank of the Nile",
        image: "assets/images/aswan1.jpg",
        lat: 23.9676,
        lng: 32.8772,
      ),
      Place(
        title: "Philae Temple",
        subtitle: "Aswan, Agilkia Island",
        image: "assets/images/aswan2.jpg",
        lat: 24.0253,
        lng: 32.8840,
      ),
    ];

    return AppBackground(
      child: SafeArea(
        child: Column(
          children: [

            /// 🔙 يظهر بس لو جاي من favorites
            if (widget.showBackButton)
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      /// 🔷 Logo
                      Center(
                        child: Image.asset(
                          'assets/images/logo_trans.png',
                          height: screenHeight * 0.14,
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// 🟡 Luxor
                      sectionHeader("Luxor"),
                      const SizedBox(height: 14),
                      placesRow(luxorPlaces, screenHeight),

                      const SizedBox(height: 26),

                      /// 🟡 Aswan
                      sectionHeader("Aswan"),
                      const SizedBox(height: 14),
                      placesRow(aswanPlaces, screenHeight),
                    ],
                  ),
                ),
              ),
            ),
          ],
>>>>>>> 7feba44 (my work before pulling)
        ),
      ),
    );
  }
<<<<<<< HEAD
=======

  /// 🟢 Row
  Widget placesRow(List<Place> places, double screenHeight) {
    return Row(
      children: [
        Expanded(child: placeCard(places[0], screenHeight)),
        const SizedBox(width: 14),
        Expanded(child: placeCard(places[1], screenHeight)),
      ],
    );
  }

  /// 🔵 Card
  Widget placeCard(Place place, double screenHeight) {
    final isFav = favoritePlaces.contains(place);

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsPage(place: place),
          ),
        ).then((_) {
          setState(() {});
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🖼 Image (🔥 بدون القلب)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
              child: Image.asset(
                place.image,
                height: screenHeight * 0.17,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            /// 📝 Text
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    place.subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

/// 🟡 Section Header
Widget sectionHeader(String title) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      const Text(
        "See more",
        style: TextStyle(
          color: Color(0xFF5B6CFF),
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}

/// 🧱 Model
class Place {
  final String title;
  final String subtitle;
  final String image;
  final double lat;
  final double lng;

  Place({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.lat,
    required this.lng,
  });

  @override
  bool operator ==(Object other) {
    return other is Place &&
        other.title == title &&
        other.lat == lat &&
        other.lng == lng;
  }

  @override
  int get hashCode =>
      title.hashCode ^ lat.hashCode ^ lng.hashCode;
>>>>>>> 7feba44 (my work before pulling)
}
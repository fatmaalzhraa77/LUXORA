import 'package:flutter/material.dart';
import '../../widgets/app_background.dart';
import 'details_screen.dart';

class ExploreScreen extends StatefulWidget {
  final bool showBackButton;

  const ExploreScreen({super.key, this.showBackButton = false});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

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
                      Center(
                        child: Image.asset(
                          'assets/images/logo_trans.png',
                          height: screenHeight * 0.14,
                        ),
                      ),
                      const SizedBox(height: 20),
                      sectionHeader(context, "Luxor"),
                      const SizedBox(height: 14),
                      placesRow(luxorPlaces, screenHeight),
                      const SizedBox(height: 26),
                      sectionHeader(context, "Aswan"),
                      const SizedBox(height: 14),
                      placesRow(aswanPlaces, screenHeight),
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

  Widget placesRow(List<Place> places, double screenHeight) {
    return Row(
      children: [
        Expanded(child: placeCard(places[0], screenHeight)),
        const SizedBox(width: 14),
        Expanded(child: placeCard(places[1], screenHeight)),
      ],
    );
  }

  Widget placeCard(Place place, double screenHeight) {
    //final isFav = favoritePlaces.contains(place);
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsPage(
              title: place.title,
              subtitle: place.subtitle,
              image: place.image,
              lat: place.lat,
              lng: place.lng,
              about:
                  'This is a beautiful historical place in Egypt worth visiting...',
            ),
          ),
        ).then((_) {
          setState(() {});
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.shadow.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    place.subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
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

Widget sectionHeader(BuildContext context, String title) {
  final theme = Theme.of(context);
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: theme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      Text(
        "See more",
        style: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.w500,
        ),
      ),
    ],
  );
}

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
}
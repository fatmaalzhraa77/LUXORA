import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'favorites.dart';

class DetailsPage extends StatefulWidget {
  final dynamic place;

  const DetailsPage({super.key, required this.place});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {

  @override
  Widget build(BuildContext context) {
    final LatLng location =
        LatLng(widget.place.lat, widget.place.lng);

    final isFav = favoritePlaces.contains(widget.place); // 🔥 يتحدث كل build

    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.place.title,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              widget.place.subtitle,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),

      body: Column(
        children: [

          /// 🗺️ Map
          SizedBox(
            height: 180,
            child: FlutterMap(
              options: MapOptions(
                initialCenter: location,
                initialZoom: 14,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: location,
                      width: 40,
                      height: 40,
                      child: const Icon(
                        Icons.location_on,
                        color: Colors.red,
                        size: 35,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          /// Content
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(top: 16),
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// 🖼 Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      widget.place.image,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    widget.place.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    widget.place.subtitle,
                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "ABOUT",
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "This is a beautiful historical place in Egypt worth visiting...",
                    style: TextStyle(fontSize: 13, height: 1.5),
                  ),

                  const Spacer(),

                  /// ❤️ Favorite Button (🔥 FIXED)
                  Center(
                    child: GestureDetector(
                      onTap: () async {
                        setState(() {
                          if (favoritePlaces.contains(widget.place)) {
                            favoritePlaces.remove(widget.place);
                          } else {
                            favoritePlaces.add(widget.place);
                          }
                        });

                        await saveFavorites(); // 🔥 مهم جداً
                      },
                      child: Container(
                        width: 160,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          favoritePlaces.contains(widget.place)
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: favoritePlaces.contains(widget.place)
                              ? Colors.red
                              : Colors.black,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
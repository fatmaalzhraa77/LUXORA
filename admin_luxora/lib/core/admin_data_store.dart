import 'package:flutter/foundation.dart';

class AdminUser {
  AdminUser({
    required this.id,
    required this.name,
    required this.email,
    this.blocked = false,
    required this.createdAt,
  });

  final String id;
  String name;
  String email;
  bool blocked;
  final DateTime createdAt;
}

class Landmark {
  Landmark({
    required this.id,
    required this.name,
    required this.description,
    required this.lat,
    required this.lng,
    required this.photoUrl,
  });

  final String id;
  String name;
  String description;
  double lat;
  double lng;
  String photoUrl;
}

class AdminDataStore extends ChangeNotifier {
  AdminDataStore() {
    _seed();
  }

  final List<AdminUser> _users = [];
  final List<Landmark> _landmarks = [];

  List<AdminUser> get users => List.unmodifiable(_users);
  List<Landmark> get landmarks => List.unmodifiable(_landmarks);

  int get userCount => _users.length;
  int get landmarkCount => _landmarks.length;

  List<AdminUser> get recentUsers {
    final sorted = [..._users]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted.take(5).toList();
  }

  List<AdminUser> searchUsers(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return List.unmodifiable(_users);
    return _users
        .where(
          (u) =>
              u.name.toLowerCase().contains(q) ||
              u.email.toLowerCase().contains(q),
        )
        .toList();
  }

  void addUser({
    required String name,
    required String email,
  }) {
    _users.add(
      AdminUser(
        id: 'u_${DateTime.now().microsecondsSinceEpoch}',
        name: name,
        email: email,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void updateUser(AdminUser user, {String? name, String? email}) {
    if (name != null) user.name = name;
    if (email != null) user.email = email;
    notifyListeners();
  }

  void deleteUser(AdminUser user) {
    _users.remove(user);
    notifyListeners();
  }

  void setUserBlocked(AdminUser user, bool blocked) {
    user.blocked = blocked;
    notifyListeners();
  }

  void addLandmark({
    required String name,
    required String description,
    required double lat,
    required double lng,
    required String photoUrl,
  }) {
    _landmarks.add(
      Landmark(
        id: 'l_${DateTime.now().microsecondsSinceEpoch}',
        name: name,
        description: description,
        lat: lat,
        lng: lng,
        photoUrl: photoUrl,
      ),
    );
    notifyListeners();
  }

  void updateLandmark(
    Landmark lm, {
    String? name,
    String? description,
    double? lat,
    double? lng,
    String? photoUrl,
  }) {
    if (name != null) lm.name = name;
    if (description != null) lm.description = description;
    if (lat != null) lm.lat = lat;
    if (lng != null) lm.lng = lng;
    if (photoUrl != null) lm.photoUrl = photoUrl;
    notifyListeners();
  }

  void deleteLandmark(Landmark lm) {
    _landmarks.remove(lm);
    notifyListeners();
  }

  void _seed() {
    final now = DateTime.now();
    _users.addAll([
      AdminUser(
        id: 'u1',
        name: 'Sara Ahmed',
        email: 'sara@example.com',
        createdAt: now.subtract(const Duration(days: 2)),
      ),
      AdminUser(
        id: 'u2',
        name: 'Omar Hassan',
        email: 'omar@example.com',
        blocked: true,
        createdAt: now.subtract(const Duration(days: 5)),
      ),
      AdminUser(
        id: 'u3',
        name: 'Nour Ali',
        email: 'nour@example.com',
        createdAt: now.subtract(const Duration(hours: 6)),
      ),
    ]);

    _landmarks.addAll([
      Landmark(
        id: 'l1',
        name: 'Luxor Temple',
        description: 'Ancient Egyptian temple complex on the east bank of the Nile.',
        lat: 25.6996,
        lng: 32.6396,
        photoUrl: 'https://images.unsplash.com/photo-1568322445389-f64ac2515020?w=800',
      ),
      Landmark(
        id: 'l2',
        name: 'Temple of Hatshepsut',
        description: 'Mortuary temple at Deir el-Bahari, dedicated to Amun and the queen.',
        lat: 25.7382,
        lng: 32.6066,
        photoUrl: 'https://images.unsplash.com/photo-1544735716-392fe2489ffa?w=800',
      ),
      Landmark(
        id: 'l3',
        name: 'Philae Temple',
        description: 'Island temple complex near Aswan, relocated during the Aswan Dam project.',
        lat: 24.0253,
        lng: 32.8840,
        photoUrl: 'https://images.unsplash.com/photo-1539650116574-75c0c6d73a6e?w=800',
      ),
    ]);
  }
}

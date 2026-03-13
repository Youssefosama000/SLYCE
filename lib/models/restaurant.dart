import 'menu_item.dart';

class OpeningHours {
  final String day;
  final String open;
  final String close;

  const OpeningHours({required this.day, required this.open, required this.close});
}

class Restaurant {
  final String id;
  final String name;
  final String bannerUrl;
  final String logoUrl;
  final String location;
  final String phone;
  final double rating;
  final List<OpeningHours> openingHours;
  final List<MenuItem> menu;
  final List<String> categories;

  const Restaurant({
    required this.id,
    required this.name,
    required this.bannerUrl,
    required this.logoUrl,
    required this.location,
    required this.phone,
    required this.rating,
    required this.openingHours,
    required this.menu,
    required this.categories,
  });

  List<MenuItem> menuByCategory(String category) =>
      menu.where((item) => item.category == category).toList();
}

import 'package:flutter/material.dart';

class Category {
  final int id;
  final String nameEn;
  final String nameAr;
  final String imagePath;
  final IconData icon;

  Category({
    required this.id,
    required this.nameEn,
    required this.nameAr,
    required this.imagePath,
    required this.icon,
  });

  static List<Category> categories = [
    Category(
      id: 1,
      nameEn: "Sport",
      nameAr: "رياضة",
      imagePath: 'assets/images/Sport.png',
      icon: Icons.sports_soccer,
    ),
    Category(
      id: 2,
      nameEn: "Birthday",
      nameAr: "عيد ميلاد",
      imagePath: 'assets/images/birthday.png',
      icon: Icons.cake,
    ),
    Category(
      id: 3,
      nameEn: "Meeting",
      nameAr: "اجتماع",
      imagePath: 'assets/images/meeting.png',
      icon: Icons.people,
    ),
    Category(
      id: 4,
      nameEn: "Gaming",
      nameAr: "ألعاب",
      imagePath: 'assets/images/gaming.png',
      icon: Icons.videogame_asset,
    ),
    Category(
      id: 5,
      nameEn: "Eating",
      nameAr: "طعام",
      imagePath: 'assets/images/eating.png',
      icon: Icons.restaurant,
    ),
    Category(
      id: 6,
      nameEn: "Holiday",
      nameAr: "عطلة",
      imagePath: 'assets/images/holiday.png',
      icon: Icons.flight_takeoff,
    ),
    Category(
      id: 7,
      nameEn: "Exhibition",
      nameAr: "معرض",
      imagePath: 'assets/images/exhibition.png',
      icon: Icons.art_track,
    ),
    Category(
      id: 8,
      nameEn: "Workshop",
      nameAr: "ورشة عمل",
      imagePath: 'assets/images/workshop.png',
      icon: Icons.build,
    ),
    Category(
      id: 9,
      nameEn: "Book Club",
      nameAr: "نادي الكتاب",
      imagePath: 'assets/images/book_club.png',
      icon: Icons.book,
    ),
  ];


}
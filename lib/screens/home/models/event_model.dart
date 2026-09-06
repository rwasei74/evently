import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/utils/app_assets.dart';

class EventModel {
  String id;
  String title;
  String categoryKey;
  String date;
  String time;
  String description;
  String imageLight;
  String imageDark;
  bool isFavorite;

  EventModel({
    required this.id,
    required this.title,
    required this.categoryKey,
    required this.date,
    this.time = '12:00 PM',
    this.description = '',
    required this.imageLight,
    required this.imageDark,
    this.isFavorite = false,
  });

  /// تحويل من Firestore document إلى EventModel
  factory EventModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final categoryKey = data['categoryKey'] as String? ?? 'sport';

    return EventModel(
      id: doc.id,
      title: data['title'] as String? ?? '',
      categoryKey: categoryKey,
      date: data['date'] as String? ?? '',
      time: data['time'] as String? ?? '12:00 PM',
      description: data['description'] as String? ?? '',
      imageLight: _getImageForCategory(categoryKey, isDark: false),
      imageDark: _getImageForCategory(categoryKey, isDark: true),
      isFavorite: data['isFavorite'] as bool? ?? false,
    );
  }

  /// تحويل من EventModel إلى Map لحفظه في Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'categoryKey': categoryKey,
      'date': date,
      'time': time,
      'description': description,
      'isFavorite': isFavorite,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  /// تحويل إلى Map لتحديث Firestore (بدون createdAt)
  Map<String, dynamic> toFirestoreUpdate() {
    return {
      'title': title,
      'categoryKey': categoryKey,
      'date': date,
      'time': time,
      'description': description,
      'isFavorite': isFavorite,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  /// ربط الـ categoryKey بالصور المناسبة
  static String _getImageForCategory(String key, {required bool isDark}) {
    switch (key) {
      case 'sport':
        return isDark ? AppAssets.sportDark : AppAssets.sportLight;
      case 'birthday':
        return isDark ? AppAssets.birthdayDark : AppAssets.birthdayLight;
      case 'meeting':
        return isDark ? AppAssets.meetingDark : AppAssets.meetingLight;
      case 'exhibition':
        return isDark ? AppAssets.exhibitionDark : AppAssets.exhibitionLight;
      case 'bookClub':
      default:
        return isDark ? AppAssets.bookClubDark : AppAssets.bookClubLight;
    }
  }

  /// نسخة مُعدَّلة من EventModel
  EventModel copyWith({
    String? id,
    String? title,
    String? categoryKey,
    String? date,
    String? time,
    String? description,
    String? imageLight,
    String? imageDark,
    bool? isFavorite,
  }) {
    return EventModel(
      id: id ?? this.id,
      title: title ?? this.title,
      categoryKey: categoryKey ?? this.categoryKey,
      date: date ?? this.date,
      time: time ?? this.time,
      description: description ?? this.description,
      imageLight: imageLight ?? this.imageLight,
      imageDark: imageDark ?? this.imageDark,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

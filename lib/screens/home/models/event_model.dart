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
    this.time = '12:12 PM',
    this.description =
        'Lorem ipsum dolor sit amet consectetur. Vulputate eleifend suscipit eget neque senectus a. Nulla at non malesuada odio duis lectus amet nisi sit. Risus hac enim maecenas auctor et. At cras massa diam porta facilisi lacus purus. Iaculis eget quis ut amet. Sit ac malesuada nisi quis feugiat.',
    required this.imageLight,
    required this.imageDark,
    this.isFavorite = false,
  });

  static List<EventModel> getSampleEvents() {
    return [
      EventModel(
        id: '1',
        title: 'We’re going to play football',
        categoryKey: 'sport',
        date: '21 January',
        time: '12:12 PM',
        imageLight: AppAssets.sportLight,
        imageDark: AppAssets.sportDark,
        isFavorite: true,
      ),
      EventModel(
        id: '2',
        title: 'This is a Birthday Party',
        categoryKey: 'birthday',
        date: '21 Jan',
        time: '08:00 PM',
        imageLight: AppAssets.birthdayLight,
        imageDark: AppAssets.birthdayDark,
        isFavorite: true,
      ),
      EventModel(
        id: '3',
        title: 'Meeting for Updating The Development Method',
        categoryKey: 'meeting',
        date: '22 Jan',
        time: '10:30 AM',
        imageLight: AppAssets.meetingLight,
        imageDark: AppAssets.meetingDark,
        isFavorite: false,
      ),
      EventModel(
        id: '4',
        title: 'Exhibition of Modern & Digital Art',
        categoryKey: 'exhibition',
        date: '23 Jan',
        time: '04:00 PM',
        imageLight: AppAssets.exhibitionLight,
        imageDark: AppAssets.exhibitionDark,
        isFavorite: false,
      ),
      EventModel(
        id: '5',
        title: 'Reading book club',
        categoryKey: 'bookClub',
        date: 'Jan 30, 2026',
        time: '11:22 PM',
        imageLight: AppAssets.bookClubLight,
        imageDark: AppAssets.bookClubDark,
        isFavorite: false,
      ),
    ];
  }
}

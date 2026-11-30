
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ScheduleMatch {
  final String id;
  final int day;
  final int hour;
  final int minute;

  final String category;
  final String matchType;

  final String team1;
  final String team1Color;
  final String team1flag;

  final String team2;
  final String team2Color;
  final String team2flag;

  final String textColor;

  const ScheduleMatch({
    required this.id,
    required this.day,
    required this.hour,
    required this.minute,
    required this.category,
    required this.matchType,
    required this.team1,
    required this.team1Color,
    required this.team1flag,
    required this.team2,
    required this.team2Color,
    required this.team2flag,
    this.textColor = 'WHITE',
  });

  // Convert PKT to UTC for Firestore Timestamp
  Timestamp get firestoreDate {
    final utcDate = DateTime.utc(
      2026,
      11,
      day,
      hour,
      minute,
    ).subtract(const Duration(hours: 5));

    return Timestamp.fromDate(utcDate);
  }

  Map<String, dynamic> toFirestore() {
    return {
      'category': category,
      'date': firestoreDate,
      'matchType': matchType,
      'team1': team1,
      'team1Color': team1Color,
      'team1flag': team1flag,
      'team2': team2,
      'team2Color': team2Color,
      'team2flag': team2flag,
      'textColor': textColor,
    };
  }
}

class CricketScheduleUpload extends StatefulWidget {
  const CricketScheduleUpload({super.key});

  @override
  State<CricketScheduleUpload> createState() =>
      _CricketScheduleUploadState();
}

class _CricketScheduleUploadState
    extends State<CricketScheduleUpload> {

  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  bool isUploading = false;
  int uploadedCount = 0;

  // ==========================================
  // INTERNATIONAL COUNTRY FLAGS
  // ==========================================

  static const String irelandFlag =
      'https://flagcdn.com/w320/ie.png';

  static const String zimbabweFlag =
      'https://flagcdn.com/w320/zw.png';

  static const String indiaFlag =
      'https://flagcdn.com/w320/in.png';

  static const String englandFlag =
      'https://flagcdn.com/w320/gb.png';

  static const String australiaFlag =
      'https://flagcdn.com/w320/au.png';

  static const String sriLankaFlag =
      'https://flagcdn.com/w320/lk.png';

  // ==========================================
  // WBBL TEAM LOGOS
  // ==========================================

  static const String renegadesLogo =
      'https://sportcolorcodes.com/wp-content/uploads/2024/05/Melbourne-Renegades-png-logo.png';

  static const String starsLogo =
      'https://p1.hiclipart.com/preview/347/413/286/stars-big-bash-league-logo-womens-big-bash-league-cricket-melbourne-stars-australia-national-cricket-team-twenty20-png-clipart.jpg';

  static const String sixersLogo =
      'https://a.espncdn.com/i/teamlogos/cricket/500/509673.png';

  static const String thunderLogo =
      'https://img1.hscicdn.com/image/upload/f_auto/lsci/db/PICTURES/CMS/313400/313472.logo.png';

  static const String heatLogo =
      'https://toppng.com/uploads/preview/brisbane-heat-logo-115507246676pi3yvcqlp.png';

  static const String scorchersLogo =
      'https://www.pngkey.com/png/detail/967-9674957_bbl-perth-scorchers-logo.png';

  static const String strikersLogo =
      'https://icon2.cleanpng.com/20180705/tts/aaw1jiqyn.webp';

  static const String hurricanesLogo =
      'https://www.pngkey.com/png/full/788-7889897_hobart-hurricanes-png-logo-big-bash-teams.png';

  // ==========================================
  // ILT20 TEAM LOGOS
  // ==========================================

  static const String miEmiratesLogo =
      'https://www.ilt20.ae/assets/team/logos/MI.png';

  static const String desertVipersLogo =
      'https://www.ilt20.ae/assets/team/logos/DV.png';

  static const String gulfGiantsLogo =
      'https://www.ilt20.ae/assets/team/logos/GG.png';

  static const String dubaiCapitalsLogo =
      'https://www.ilt20.ae/assets/team/logos/DC.png';

  static const String knightRidersLogo =
      'https://www.ilt20.ae/assets/team/logos/ADKR.png';

  static const String sharjahWarriorzLogo =
      'https://www.ilt20.ae/assets/team/logos/SW.png';

  // ==========================================
  // TEAM COLORS
  // ==========================================

  static const String irelandColor = '#169B62';
  static const String zimbabweColor = '#D40000';

  static const String indiaColor = '#FF9933';
  static const String englandColor = '#1C3D75';
  static const String australiaColor = '#FFCC00';
  static const String sriLankaColor = '#1C4C86';

  // ==========================================
  // MATCH SCHEDULE
  // 28, 29, 30 NOVEMBER 2026
  // All times are Pakistan Standard Time
  // ==========================================

  static const List<ScheduleMatch> matches = [

    // ==========================================
    // 28 NOVEMBER 2026
    // ==========================================

    // Ireland A vs Zimbabwe A

    ScheduleMatch(
      id: 'schedule_20261128_ireland_zimbabwe_a',
      day: 28,
      hour: 12,
      minute: 30,
      category: 'Ireland A Tour of Zimbabwe',
      matchType: '5th 50-OVER',

      team1: 'Ireland A',
      team1Color: irelandColor,
      team1flag: irelandFlag,

      team2: 'Zimbabwe A',
      team2Color: zimbabweColor,
      team2flag: zimbabweFlag,
    ),

    // India U19 vs England U19

    ScheduleMatch(
      id: 'schedule_20261128_u19',
      day: 28,
      hour: 12,
      minute: 30,
      category: 'England Women U19 Tour of India',
      matchType: '2nd T20I',

      team1: 'India Women U19',
      team1Color: indiaColor,
      team1flag: indiaFlag,

      team2: 'England Women U19',
      team2Color: englandColor,
      team2flag: englandFlag,
    ),

    // WBBL 37

    ScheduleMatch(
      id: 'schedule_20261128_wbbl_37',
      day: 28,
      hour: 13,
      minute: 10,
      category: 'Women Big Bash League',
      matchType: '37th Match',

      team1: 'Melbourne Renegades Women',
      team1Color: '#E32636',
      team1flag: renegadesLogo,

      team2: 'Melbourne Stars Women',
      team2Color: '#00843D',
      team2flag: starsLogo,
    ),

    // WBBL 38

    ScheduleMatch(
      id: 'schedule_20261128_wbbl_38',
      day: 28,
      hour: 13,
      minute: 10,
      category: 'Women Big Bash League',
      matchType: '38th Match',

      team1: 'Sydney Thunder Women',
      team1Color: '#A6CE39',
      team1flag: thunderLogo,

      team2: 'Sydney Sixers Women',
      team2Color: '#E32636',
      team2flag: sixersLogo,
    ),

    // ILT20 9

    ScheduleMatch(
      id: 'schedule_20261128_ilt20_09',
      day: 28,
      hour: 15,
      minute: 0,
      category: 'International League T20',
      matchType: '9th Match',

      team1: 'Desert Vipers',
      team1Color: '#E32636',
      team1flag: desertVipersLogo,

      team2: 'MI Emirates',
      team2Color: '#D71920',
      team2flag: miEmiratesLogo,
    ),

    // ILT20 10

    ScheduleMatch(
      id: 'schedule_20261128_ilt20_10',
      day: 28,
      hour: 19,
      minute: 30,
      category: 'International League T20',
      matchType: '10th Match',

      team1: 'Dubai Capitals',
      team1Color: '#D71920',
      team1flag: dubaiCapitalsLogo,

      team2: 'Gulf Giants',
      team2Color: '#F4B223',
      team2flag: gulfGiantsLogo,
    ),

    // ==========================================
    // 29 NOVEMBER 2026
    // ==========================================

    // WBBL 39

    ScheduleMatch(
      id: 'schedule_20261129_wbbl_39',
      day: 29,
      hour: 6,
      minute: 0,
      category: 'Women Big Bash League',
      matchType: '39th Match',

      team1: 'Brisbane Heat Women',
      team1Color: '#00A6A6',
      team1flag: heatLogo,

      team2: 'Perth Scorchers Women',
      team2Color: '#F9A825',
      team2flag: scorchersLogo,
    ),

    // WBBL 40

    ScheduleMatch(
      id: 'schedule_20261129_wbbl_40',
      day: 29,
      hour: 9,
      minute: 30,
      category: 'Women Big Bash League',
      matchType: '40th Match',

      team1: 'Adelaide Strikers Women',
      team1Color: '#1565C0',
      team1flag: strikersLogo,

      team2: 'Hobart Hurricanes Women',
      team2Color: '#5B2C83',
      team2flag: hurricanesLogo,
    ),

    // Australia vs England

    ScheduleMatch(
      id: 'schedule_20261129_aus_eng_t20i',
      day: 29,
      hour: 13,
      minute: 15,
      category: 'England Tour of Australia',
      matchType: '4th T20I',

      team1: 'Australia',
      team1Color: australiaColor,
      team1flag: australiaFlag,

      team2: 'England',
      team2Color: englandColor,
      team2flag: englandFlag,
    ),

    // ILT20 11

    ScheduleMatch(
      id: 'schedule_20261129_ilt20_11',
      day: 29,
      hour: 15,
      minute: 0,
      category: 'International League T20',
      matchType: '11th Match',

      team1: 'Abu Dhabi Knight Riders',
      team1Color: '#6A1B9A',
      team1flag: knightRidersLogo,

      team2: 'Sharjah Warriorz',
      team2Color: '#E8B923',
      team2flag: sharjahWarriorzLogo,
    ),

    // Asia Cup Rising Stars Final

    ScheduleMatch(
      id: 'schedule_20261129_asia_rising_final',
      day: 29,
      hour: 15,
      minute: 0,
      category: 'Asia Cup Rising Stars',
      matchType: 'Final',

      team1: 'TBC',
      team1Color: '#555555',
      team1flag: '',

      team2: 'TBC',
      team2Color: '#555555',
      team2flag: '',
    ),

    // ILT20 12

    ScheduleMatch(
      id: 'schedule_20261129_ilt20_12',
      day: 29,
      hour: 19,
      minute: 30,
      category: 'International League T20',
      matchType: '12th Match',

      team1: 'Desert Vipers',
      team1Color: '#E32636',
      team1flag: desertVipersLogo,

      team2: 'Gulf Giants',
      team2Color: '#F4B223',
      team2flag: gulfGiantsLogo,
    ),

    // ==========================================
    // 30 NOVEMBER 2026
    // ==========================================

    // England A Women vs India A Women

    ScheduleMatch(
      id: 'schedule_20261130_eng_ind_a_women',
      day: 30,
      hour: 12,
      minute: 30,
      category: 'England A Women Tour of India',
      matchType: '1st T20',

      team1: 'England A Women',
      team1Color: englandColor,
      team1flag: englandFlag,

      team2: 'India A Women',
      team2Color: indiaColor,
      team2flag: indiaFlag,
    ),

    // ILT20 13

    ScheduleMatch(
      id: 'schedule_20261130_ilt20_13',
      day: 30,
      hour: 19,
      minute: 30,
      category: 'International League T20',
      matchType: '13th Match',

      team1: 'Abu Dhabi Knight Riders',
      team1Color: '#6A1B9A',
      team1flag: knightRidersLogo,

      team2: 'MI Emirates',
      team2Color: '#D71920',
      team2flag: miEmiratesLogo,
    ),
  ];

  // ==========================================
  // UPLOAD ALL MATCHES TO FIRESTORE
  // ==========================================

  Future<void> uploadSchedule() async {
    if (isUploading) return;

    setState(() {
      isUploading = true;
      uploadedCount = 0;
    });

    try {
      final collection = firestore.collection('schedule');

      final batch = firestore.batch();

      for (final match in matches) {
        final docRef = collection.doc(match.id);

        batch.set(
          docRef,
          match.toFirestore(),
        );
      }

      await batch.commit();

      if (!mounted) return;

      setState(() {
        uploadedCount = matches.length;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Successfully uploaded ${matches.length} matches!',
          ),
          backgroundColor: Colors.green,
        ),
      );

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Upload failed: $e'),
          backgroundColor: Colors.red,
        ),
      );

    } finally {
      if (mounted) {
        setState(() {
          isUploading = false;
        });
      }
    }
  }

  // ==========================================
  // DATE & TIME
  // ==========================================

  String getDate(int day) {
    return '$day November 2026';
  }

  String getTime(ScheduleMatch match) {
    final hour = match.hour.toString().padLeft(2, '0');
    final minute = match.minute.toString().padLeft(2, '0');

    return '$hour:$minute PKT';
  }

  // ==========================================
  // COLOR HELPER
  // ==========================================

  Color getTeamColor(String hex) {
    return Color(
      int.parse(hex.replaceFirst('#', '0xFF')),
    );
  }

  // ==========================================
  // TEAM LOGO WIDGET
  // ==========================================

  Widget teamLogo(String url, String color) {
    return Container(
      height: 42,
      width: 42,
      padding: const EdgeInsets.all(4),

      decoration: BoxDecoration(
        color: getTeamColor(color).withOpacity(0.12),
        shape: BoxShape.circle,
      ),

      child: url.isEmpty
          ? const Icon(
        Icons.sports_cricket,
        size: 22,
        color: Colors.grey,
      )
          : ClipOval(
        child: Image.network(
          url,
          fit: BoxFit.contain,

          errorBuilder: (context, error, stackTrace) {
            return const Icon(
              Icons.sports_cricket,
              color: Colors.grey,
            );
          },
        ),
      ),
    );
  }

  // ==========================================
  // MATCH CARD
  // ==========================================

  Widget matchCard(ScheduleMatch match) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 1,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),

      child: Padding(
        padding: const EdgeInsets.all(14),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(
              match.category,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 14),

            Row(
              children: [

                teamLogo(
                  match.team1flag,
                  match.team1Color,
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Text(
                    match.team1,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),

                const Text(
                  'VS',
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(width: 8),

                teamLogo(
                  match.team2flag,
                  match.team2Color,
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Text(
                    match.team2,
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                Text(
                  match.matchType,
                  style: const TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 12,
                  ),
                ),

                Text(
                  getTime(match),
                  style: const TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // MAIN UI
  // ==========================================

  @override
  Widget build(BuildContext context) {

    final groupedMatches = <int, List<ScheduleMatch>>{
      28: matches.where((m) => m.day == 28).toList(),
      29: matches.where((m) => m.day == 29).toList(),
      30: matches.where((m) => m.day == 30).toList(),
    };

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),

      appBar: AppBar(
        title: const Text(
          'Cricket Schedule Upload',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        backgroundColor: const Color(0xFF234D42),
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Column(
        children: [

          // HEADER

          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: const Color(0xFF234D42),
              borderRadius: BorderRadius.circular(16),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                const Text(
                  'UPCOMING CRICKET MATCHES',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  '${matches.length} Matches',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  '28 - 30 November 2026 | Pakistan Time',
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          // MATCH LIST

          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),

              children: groupedMatches.entries.map((entry) {

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                      ),

                      child: Text(
                        getDate(entry.key),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    ...entry.value.map((match) {
                      return matchCard(match);
                    }),
                  ],
                );
              }).toList(),
            ),
          ),

          // UPLOAD BUTTON

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.white,

            child: Column(
              children: [

                if (uploadedCount > 0)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),

                    child: Text(
                      '$uploadedCount matches uploaded successfully!',
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                SizedBox(
                  height: 52,
                  width: double.infinity,

                  child: ElevatedButton.icon(

                    onPressed: isUploading
                        ? null
                        : uploadSchedule,

                    icon: isUploading
                        ? const SizedBox(
                      height: 20,
                      width: 20,

                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : const Icon(Icons.cloud_upload),

                    label: Text(
                      isUploading
                          ? 'Uploading...'
                          : 'UPLOAD ALL ${matches.length} MATCHES',
                    ),

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF234D42),
                      foregroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//prayer times
import 'dart:ui';

import 'package:flutter/material.dart';

const String kPrayerTableName = "prayer_times";
const String kYearPrayerTimeColumn='year_prayer_times';
const String kMonthPrayerTimeColumn='month_prayer_times';
const String kDayPrayerTimeColumn='day_prayer_times';
const String kFajrPrayerTimeColumn='fajr_prayer_times';
const String kShoruqPrayerTimeColumn='shoruq_prayer_times';
const String kDouhrPrayerTimeColumn='douhr_prayer_times';
const String kAsrPrayerTimeColumn='asr_prayer_times';
const String kMaghribPrayerTimeColumn='maghrib_prayer_times';
const String kIshaPrayerTimeColumn='isha_prayer_times';

const hafsStyle =  TextStyle(
  fontSize: 23.55,
  fontFamily: "hafs",
);

const hafsStyle2 =  TextStyle(
  fontSize: 23.55,
  fontFamily: "hafs2",
);
const smartHafsStyle =  TextStyle(
  fontSize: 23.55,
  fontFamily: "hafsSmart",
);

const String kTasbihTableName = 'tasbih';
const String kId = 'id';
const String kZikr = 'zikr';
const String kTranslation = 'translation';
const String kTransliteration = 'transliteration';
const String kCycleLength = 'cycle_length';
const String kCompletedCycles = 'completed_cycles';
const String kCurrentCount = 'current_count';


const int kAzkarNotificationId = 999;
// ===============================
// Prayer Notification IDs
// ===============================

// -------- Fajer --------
const List<int> fajerNotificationIds = [
  11000,
  21000,
  31000,
  41000,
  51000,
  61000,
  71000,
];

// -------- Shoruq --------
const List<int> shoruqNotificationIds = [
  11001,
  21001,
  31001,
  41001,
  51001,
  61001,
  71001,
];

// -------- Douhr --------
const List<int> douhrNotificationIds = [
  11002,
  21002,
  31002,
  41002,
  51002,
  61002,
  71002,
];

// -------- Asr --------
const List<int> asrNotificationIds = [
  11003,
  21003,
  31003,
  41003,
  51003,
  61003,
  71003,
];

// -------- Maghrib --------
const List<int> maghribNotificationIds = [
  11004,
  21004,
  31004,
  41004,
  51004,
  61004,
  71004,
];

// -------- Isha --------
const List<int> ishaNotificationIds = [
  11005,
  21005,
  31005,
  41005,
  51005,
  61005,
  71005,
];

// ===============================
// Map for easy access
// ===============================
const Map<String, List<int>> prayerNotificationIds = {
  kFajerId: fajerNotificationIds,
  kShoruqId: shoruqNotificationIds,
  kDouhrId: douhrNotificationIds,
  kAsrId: asrNotificationIds,
  kMaghribId: maghribNotificationIds,
  kIshaId: ishaNotificationIds,
};




 const String kFajerId = kFajrPrayerTimeColumn;
 const String kShoruqId = kShoruqPrayerTimeColumn;
 const String kDouhrId = kDouhrPrayerTimeColumn;
 const String kAsrId = kAsrPrayerTimeColumn;
 const String kMaghribId = kMaghribPrayerTimeColumn;
 const String kIshaId = kIshaPrayerTimeColumn;


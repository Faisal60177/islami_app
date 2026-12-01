import 'dart:convert';
import 'dart:io';

const dir = 'lib/core/l10n';

const Map<String, Map<String, String>> newKeys = {
  'setAlarm': {
    'en': 'Set Alarm', 'ar': 'ضبط المنبه', 'bn': 'অ্যালার্ম সেট করুন',
    'ur': 'الارم سیٹ کریں', 'tr': 'Alarm Kur', 'id': 'Atur Alarm',
    'ms': 'Tetapkan Penggera', 'fr': "Définir l'alarme",
    'de': 'Alarm einstellen', 'ru': 'Установить будильник',
  },
  'farzPrayers': {
    'en': 'Farz Prayers', 'ar': 'الصلوات الفريضة', 'bn': 'ফরজ নামাজ',
    'ur': 'فرض نمازیں', 'tr': 'Farz Namazlar', 'id': 'Shalat Wajib',
    'ms': 'Solat Fardhu', 'fr': 'Prières obligatoires',
    'de': 'Pflichtgebete', 'ru': 'Обязательные молитвы',
  },
  'exactTime': {
    'en': 'Exact Time', 'ar': 'الوقت بالضبط', 'bn': 'ঠিক সময়ে',
    'ur': 'عین وقت پر', 'tr': 'Tam Vaktinde', 'id': 'Tepat Waktu',
    'ms': 'Tepat Pada Masa', 'fr': 'Heure exacte',
    'de': 'Genaue Zeit', 'ru': 'Точное время',
  },
  'prayerAlarm': {
    'en': 'Prayer Alarm', 'ar': 'منبه الصلاة', 'bn': 'নামাজের অ্যালার্ম',
    'ur': 'نماز کا الارم', 'tr': 'Namaz Alarmı', 'id': 'Alarm Shalat',
    'ms': 'Penggera Solat', 'fr': 'Alarme de prière',
    'de': 'Gebetsalarm', 'ru': 'Будильник на молитву',
  },
  'alarmOn': {
    'en': 'Alarm On', 'ar': 'المنبه مفعّل', 'bn': 'অ্যালার্ম চালু',
    'ur': 'الارم آن', 'tr': 'Alarm Açık', 'id': 'Alarm Aktif',
    'ms': 'Penggera Hidup', 'fr': 'Alarme activée',
    'de': 'Alarm an', 'ru': 'Будильник включён',
  },
  'alarmOff': {
    'en': 'Alarm Off', 'ar': 'المنبه متوقف', 'bn': 'অ্যালার্ম বন্ধ',
    'ur': 'الارم آف', 'tr': 'Alarm Kapalı', 'id': 'Alarm Nonaktif',
    'ms': 'Penggera Mati', 'fr': 'Alarme désactivée',
    'de': 'Alarm aus', 'ru': 'Будильник выключен',
  },
  'prayerNotification': {
    'en': 'Prayer Notification', 'ar': 'إشعار الصلاة',
    'bn': 'নামাজের নোটিফিকেশন', 'ur': 'نماز کی اطلاع',
    'tr': 'Namaz Bildirimi', 'id': 'Notifikasi Shalat',
    'ms': 'Pemberitahuan Solat', 'fr': 'Notification de prière',
    'de': 'Gebetsbenachrichtigung', 'ru': 'Уведомление о молитве',
  },
  'waqtStartNotice': {
    'en': 'Waqt Start Notice', 'ar': 'تنبيه بدء الوقت',
    'bn': 'ওয়াক্ত শুরুর বিজ্ঞপ্তি', 'ur': 'وقت شروع ہونے کی اطلاع',
    'tr': 'Vakit Başlangıç Bildirimi', 'id': 'Pemberitahuan Awal Waktu',
    'ms': 'Notis Awal Waktu', 'fr': 'Avis de début du waqt',
    'de': 'Hinweis zum Zeitbeginn', 'ru': 'Уведомление о начале времени',
  },
  'timeAdjustment': {
    'en': 'Time Adjustment', 'ar': 'تعديل الوقت', 'bn': 'সময় সমন্বয়',
    'ur': 'وقت کی ایڈجسٹمنٹ', 'tr': 'Zaman Ayarı',
    'id': 'Penyesuaian Waktu', 'ms': 'Pelarasan Masa',
    'fr': "Réglage de l'heure", 'de': 'Zeitanpassung',
    'ru': 'Корректировка времени',
  },
  'repeat': {
    'en': 'Repeat', 'ar': 'التكرار', 'bn': 'পুনরাবৃত্তি',
    'ur': 'دہرائیں', 'tr': 'Tekrar', 'id': 'Ulangi', 'ms': 'Ulang',
    'fr': 'Répéter', 'de': 'Wiederholen', 'ru': 'Повтор',
  },
  'everyday': {
    'en': 'Everyday', 'ar': 'كل يوم', 'bn': 'প্রতিদিন',
    'ur': 'روزانہ', 'tr': 'Her Gün', 'id': 'Setiap Hari',
    'ms': 'Setiap Hari', 'fr': 'Tous les jours', 'de': 'Täglich',
    'ru': 'Каждый день',
  },
  'customDays': {
    'en': 'Custom days', 'ar': 'أيام مخصصة', 'bn': 'নির্বাচিত দিন',
    'ur': 'منتخب دن', 'tr': 'Özel Günler', 'id': 'Hari Kustom',
    'ms': 'Hari Tersuai', 'fr': 'Jours personnalisés',
    'de': 'Benutzerdefinierte Tage', 'ru': 'Выбранные дни',
  },
  'alarmSound': {
    'en': 'Alarm Sound', 'ar': 'صوت المنبه', 'bn': 'অ্যালার্মের শব্দ',
    'ur': 'الارم کی آواز', 'tr': 'Alarm Sesi', 'id': 'Suara Alarm',
    'ms': 'Bunyi Penggera', 'fr': "Son de l'alarme", 'de': 'Alarmton',
    'ru': 'Звук будильника',
  },
  'silentVibrate': {
    'en': 'Silent/vibrate', 'ar': 'صامت/اهتزاز', 'bn': 'নীরব/ভাইব্রেট',
    'ur': 'خاموش/وائبریٹ', 'tr': 'Sessiz/titreşim', 'id': 'Senyap/getar',
    'ms': 'Senyap/getar', 'fr': 'Silencieux/vibreur',
    'de': 'Stumm/Vibration', 'ru': 'Без звука/вибрация',
  },
  'longBeep': {
    'en': 'Long Beep', 'ar': 'صفير طويل', 'bn': 'দীর্ঘ বিপ',
    'ur': 'لمبی بیپ', 'tr': 'Uzun Bip', 'id': 'Bip Panjang',
    'ms': 'Bip Panjang', 'fr': 'Bip long', 'de': 'Langer Piepton',
    'ru': 'Длинный сигнал',
  },
  'adhanMakka': {
    'en': 'Adhan Makka', 'ar': 'أذان مكة', 'bn': 'মক্কার আযান',
    'ur': 'اذان مکہ', 'tr': 'Mekke Ezanı', 'id': 'Adzan Makkah',
    'ms': 'Azan Makkah', 'fr': 'Adhan de La Mecque', 'de': 'Adhan Mekka',
    'ru': 'Азан Мекки',
  },
  'vibration': {
    'en': 'Vibration', 'ar': 'الاهتزاز', 'bn': 'ভাইব্রেশন',
    'ur': 'وائبریشن', 'tr': 'Titreşim', 'id': 'Getar', 'ms': 'Getaran',
    'fr': 'Vibration', 'de': 'Vibration', 'ru': 'Вибрация',
  },
  'vibrateWithAlarm': {
    'en': 'Vibrate with Alarm', 'ar': 'اهتزاز مع المنبه',
    'bn': 'অ্যালার্মের সাথে ভাইব্রেট', 'ur': 'الارم کے ساتھ وائبریٹ',
    'tr': 'Alarmla Titret', 'id': 'Getar bersama Alarm',
    'ms': 'Getar bersama Penggera', 'fr': "Vibrer avec l'alarme",
    'de': 'Mit Alarm vibrieren', 'ru': 'Вибрация с будильником',
  },
  'minutesShort': {
    'en': '{value} min', 'ar': '{value} د', 'bn': '{value} মিনিট',
    'ur': '{value} منٹ', 'tr': '{value} dk', 'id': '{value} mnt',
    'ms': '{value} min', 'fr': '{value} min', 'de': '{value} Min.',
    'ru': '{value} мин',
  },
};

// placeholder-এর তথ্য শুধু template (en) ফাইলে লাগে
const Map<String, Map<String, dynamic>> metadata = {
  'minutesShort': {
    'placeholders': {
      'value': {'type': 'String'},
    },
  },
};

void main() {
  const enc = JsonEncoder.withIndent('  ');
  final nameRe = RegExp(r'^app_([a-z]{2})\.arb$');

  for (final file in Directory(dir).listSync().whereType<File>()) {
    final name = file.uri.pathSegments.last;
    final m = nameRe.firstMatch(name);
    if (m == null) continue;

    final code = m.group(1)!;
    final data =
    json.decode(file.readAsStringSync()) as Map<String, dynamic>;
    var added = 0;

    newKeys.forEach((key, texts) {
      if (!data.containsKey(key)) {
        data[key] = texts[code] ?? texts['en']!;
        added++;
      }
      if (code == 'en' && metadata.containsKey(key)) {
        data.putIfAbsent('@$key', () => metadata[key]);
      }
    });

    file.writeAsStringSync('${enc.convert(data)}\n');
    stdout.writeln('$name: +$added keys');
  }
  stdout.writeln('\nDone. Next: flutter gen-l10n');
}
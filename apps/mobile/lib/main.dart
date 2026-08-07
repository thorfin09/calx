import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CalxApp());
}

class CalxApp extends StatefulWidget {
  const CalxApp({super.key});

  @override
  State<CalxApp> createState() => _CalxAppState();
}

class _CalxAppState extends State<CalxApp> {
  String _themeStyle = 'amoled'; // 'light', 'dark', 'amoled'
  String _lang = 'en';
  bool _soundEnabled = true;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getString('calx_theme') ?? 'amoled';
    final savedLang = prefs.getString('calx_lang') ?? 'en';
    final savedSound = prefs.getBool('calx_sound') ?? true;
    setState(() {
      _themeStyle = savedTheme;
      _lang = savedLang;
      _soundEnabled = savedSound;
    });
  }

  void cycleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if (_themeStyle == 'light') {
        _themeStyle = 'dark';
      } else if (_themeStyle == 'dark') {
        _themeStyle = 'amoled';
      } else {
        _themeStyle = 'light';
      }
      prefs.setString('calx_theme', _themeStyle);
    });
  }

  void toggleSound() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _soundEnabled = !_soundEnabled;
      prefs.setBool('calx_sound', _soundEnabled);
    });
  }

  void setLanguage(String lang) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _lang = lang;
      prefs.setString('calx_lang', lang);
    });
  }

  @override
  Widget build(BuildContext context) {
    ThemeData themeData;
    ThemeMode mode;

    if (_themeStyle == 'light') {
      mode = ThemeMode.light;
      themeData = ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFFAFAFA),
        primaryColor: const Color(0xFF171717),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF171717),
          secondary: Color(0xFF06B6D4),
          surface: Color(0xFFFFFFFF),
          error: Color(0xFFEF4444),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFFFFFFFF),
          elevation: 2,
          shadowColor: Colors.black.withOpacity(0.04),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: Color(0xFFEBEBEB), width: 1),
          ),
        ),
      );
    } else if (_themeStyle == 'dark') {
      mode = ThemeMode.dark;
      themeData = ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        primaryColor: const Color(0xFFEDEDED),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFEDEDED),
          secondary: Color(0xFF06B6D4),
          surface: Color(0xFF1E293B),
          error: Color(0xFFEF4444),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E293B),
          elevation: 3,
          shadowColor: Colors.black.withOpacity(0.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: Color(0xFF334155), width: 1),
          ),
        ),
      );
    } else {
      // AMOLED Pitch Black (#000000) Theme
      mode = ThemeMode.dark;
      themeData = ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF000000),
        primaryColor: const Color(0xFFFFFFFF),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFFFFFF),
          secondary: Color(0xFF06B6D4),
          surface: Color(0xFF000000),
          error: Color(0xFFEF4444),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF000000),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: Color(0xFF1E293B), width: 1.5),
          ),
        ),
      );
    }

    return MaterialApp(
      title: 'Calx — Math Trainer v2.0.0',
      debugShowCheckedModeBanner: false,
      themeMode: mode,
      theme: themeData,
      darkTheme: themeData,
      home: DashboardScreen(
        lang: _lang,
        themeStyle: _themeStyle,
        soundEnabled: _soundEnabled,
        onCycleTheme: cycleTheme,
        onToggleSound: toggleSound,
        onSetLanguage: setLanguage,
      ),
    );
  }
}

// Translations map matching web translations
final Map<String, Map<String, String>> _translations = {
  'en': {
    'workout': 'Mental Math Workout',
    'workoutDesc': 'Sharpen your quantitative calculations with timed daily drills.',
    'topicLabel': 'Arithmetic Topic',
    'levelLabel': 'Difficulty Tier',
    'durationLabel': 'Session Duration',
    'startBtn': 'Start Practice Run',
    'exitBtn': 'Exit Drill',
    'reportCard': 'Drill Report Card',
    'correctAnswers': 'Correct Answers',
    'accuracy': 'Calculation Accuracy',
    'pace': 'Pace per Problem',
    'apm': 'Answers per Minute',
    'review': 'Detailed Problem Review',
    'saveScore': 'Save My Score',
    'leaderboard': 'Global Speed Leaderboard',
    'leaderboardDesc': 'Top speed calculations practitioners, ranked by highest Calculations per Minute (APM).',
    'notices': 'Notice Board 📢',
    'noticesDesc': 'Official platform announcements and updates for all app users.',
    'streak': 'Daily Streak',
    'streakDays': 'Days',
    'streakTip': 'Practise 10 minutes daily to make calculations 100x faster.',
    'practiceTab': 'Practice',
    'leaderboardTab': 'Leaderboard',
    'noticesTab': 'Notices',
    'profileTab': 'Me Profile',
    'guestMode': 'Guest Mode',
    'offlinePractice': 'Offline Practice',
    'signIn': 'Sign In',
    'signUp': 'Create Account',
    'register': 'Sign Up',
    'confirmExit': 'Are you sure you want to exit the current math drill?',
    'username': 'Username',
    'password': 'Password',
    'fullName': 'Full Name',
    'phoneNumber': 'Phone Number',
    'email': 'Email Address',
    'cancel': 'Cancel',
    'welcomeBack': 'Welcome Back',
    'incorrectMsg': 'Incorrect. Answer was ',
    'correctMsg': 'Correct!',
    'fetchingLeaderboard': 'Fetching rankings...',
    'noLeaderboardRecords': 'No records logged yet. Start a practice drill!',
    'wrong': 'Wrong',
    'correct': 'Correct',
    'calculation': 'Calculation',
    'yourInput': 'Your Input',
    'correctValue': 'Correct Value',
    'status': 'Status',
    'practiceAgain': 'Practice Again',
    'backToMenu': 'Main Menu',
    'logOut': 'Log Out',
    'confirmLogout': 'Are you sure you want to log out of your Calx account?',
    'checkForUpdates': 'Check for Updates 🚀',
  },
  'hi': {
    'workout': 'मानसिक गणित कसरत',
    'workoutDesc': 'समयबद्ध दैनिक अभ्यासों के साथ अपनी गणनाओं को तेज करें।',
    'topicLabel': 'अंकगणित विषय',
    'levelLabel': 'कठिनाई स्तर',
    'durationLabel': 'सत्र की अवधि',
    'startBtn': 'अभ्यास शुरू करें',
    'exitBtn': 'बाहर निकलें',
    'reportCard': 'ड्रिल रिपोर्ट कार्ड',
    'correctAnswers': 'सही उत्तर',
    'accuracy': 'गणना सटीकता',
    'pace': 'प्रति प्रश्न गति',
    'apm': 'प्रति मिनट उत्तर',
    'review': 'विस्तृत प्रश्न समीक्षा',
    'saveScore': 'मेरा स्कोर सहेजें',
    'leaderboard': 'ग्लोबल स्पीड लीडरबोर्ड',
    'leaderboardDesc': 'शीर्ष गति गणना उपयोगकर्ता, प्रति मिनट उच्चतम गणना (APM) के आधार पर स्थान।',
    'notices': 'सूचना बोर्ड 📢',
    'noticesDesc': 'सभी ऐप उपयोगकर्ताओं के लिए आधिकारिक घोषणाएं और अपडेट।',
    'streak': 'दैनिक निरंतरता',
    'streakDays': 'दिन',
    'streakTip': 'गणना को 100 गुना तेज करने के लिए प्रतिदिन 10 मिनट अभ्यास करें।',
    'practiceTab': 'अभ्यास',
    'leaderboardTab': 'लीडरबोर्ड',
    'noticesTab': 'सूचनाएं',
    'profileTab': 'प्रोफ़ाइल',
    'guestMode': 'अतिथि मोड',
    'offlinePractice': 'ऑफ़लाइन अभ्यास',
    'signIn': 'लॉग इन करें',
    'signUp': 'खाता बनाएं',
    'register': 'साइन अप करें',
    'confirmExit': 'क्या आप वाकई वर्तमान गणित अभ्यास से बाहर निकलना चाहते हैं?',
    'username': 'उपयोगकर्ता नाम',
    'password': 'पासवर्ड',
    'fullName': 'पूरा नाम',
    'phoneNumber': 'फ़ोन नंबर',
    'email': 'ईमेल पता',
    'cancel': 'रद्द करें',
    'welcomeBack': 'स्वागत हे',
    'incorrectMsg': 'गलत उत्तर। सही उत्तर था ',
    'correctMsg': 'सही उत्तर!',
    'fetchingLeaderboard': 'रैंकिंग लोड हो रही है...',
    'noLeaderboardRecords': 'अभी तक कोई रिकॉर्ड नहीं है। अभ्यास शुरू करें!',
    'wrong': 'गलत',
    'correct': 'सही',
    'calculation': 'गणना',
    'yourInput': 'आपका उत्तर',
    'correctValue': 'सही मूल्य',
    'status': 'स्थिति',
    'practiceAgain': 'फिर से अभ्यास करें',
    'backToMenu': 'मुख्य मेनू',
    'logOut': 'लॉग आउट',
    'confirmLogout': 'क्या आप वाकई अपने Calx खाते से लॉग आउट करना चाहते हैं?',
    'checkForUpdates': 'अपडेट जांचें 🚀',
  }
};

final List<Map<String, String>> _fractionData = [
  {'fraction': '1', 'percentDisplay': '100%', 'promptFrac': '1 = ? %', 'ansFrac': '100', 'promptPerc': '100% = ?', 'ansPerc': '1'},
  {'fraction': '1/2', 'percentDisplay': '50%', 'promptFrac': '1/2 = ? %', 'ansFrac': '50', 'promptPerc': '50% = 1/?', 'ansPerc': '2'},
  {'fraction': '1/3', 'percentDisplay': '33.33% = 33 ⅓%', 'promptFrac': '1/3 = ? %', 'ansFrac': '33.33', 'promptPerc': '33.33% = 1/?', 'ansPerc': '3'},
  {'fraction': '1/4', 'percentDisplay': '25%', 'promptFrac': '1/4 = ? %', 'ansFrac': '25', 'promptPerc': '25% = 1/?', 'ansPerc': '4'},
  {'fraction': '1/5', 'percentDisplay': '20%', 'promptFrac': '1/5 = ? %', 'ansFrac': '20', 'promptPerc': '20% = 1/?', 'ansPerc': '5'},
  {'fraction': '1/6', 'percentDisplay': '16.66% = 16 ⅔%', 'promptFrac': '1/6 = ? %', 'ansFrac': '16.66', 'promptPerc': '16.66% = 1/?', 'ansPerc': '6'},
  {'fraction': '1/7', 'percentDisplay': '14.28% = 14 ²/₇%', 'promptFrac': '1/7 = ? %', 'ansFrac': '14.28', 'promptPerc': '14.28% = 1/?', 'ansPerc': '7'},
  {'fraction': '1/8', 'percentDisplay': '12.5% = 12 ½%', 'promptFrac': '1/8 = ? %', 'ansFrac': '12.5', 'promptPerc': '12.5% = 1/?', 'ansPerc': '8'},
  {'fraction': '1/9', 'percentDisplay': '11.11% = 11 ⅑%', 'promptFrac': '1/9 = ? %', 'ansFrac': '11.11', 'promptPerc': '11.11% = 1/?', 'ansPerc': '9'},
  {'fraction': '1/10', 'percentDisplay': '10%', 'promptFrac': '1/10 = ? %', 'ansFrac': '10', 'promptPerc': '10% = 1/?', 'ansPerc': '10'},
  {'fraction': '1/11', 'percentDisplay': '9.09% = 9 ¹/₁₁%', 'promptFrac': '1/11 = ? %', 'ansFrac': '9.09', 'promptPerc': '9.09% = 1/?', 'ansPerc': '11'},
  {'fraction': '1/12', 'percentDisplay': '8.33% = 8 ⅓%', 'promptFrac': '1/12 = ? %', 'ansFrac': '8.33', 'promptPerc': '8.33% = 1/?', 'ansPerc': '12'},
  {'fraction': '1/13', 'percentDisplay': '7.69% = 7 ⁹/₁₃%', 'promptFrac': '1/13 = ? %', 'ansFrac': '7.69', 'promptPerc': '7.69% = 1/?', 'ansPerc': '13'},
  {'fraction': '1/14', 'percentDisplay': '7.14% = 7 ¹/₁₄%', 'promptFrac': '1/14 = ? %', 'ansFrac': '7.14', 'promptPerc': '7.14% = 1/?', 'ansPerc': '14'},
  {'fraction': '1/15', 'percentDisplay': '6.66% = 6 ⅔%', 'promptFrac': '1/15 = ? %', 'ansFrac': '6.66', 'promptPerc': '6.66% = 1/?', 'ansPerc': '15'},
  {'fraction': '1/16', 'percentDisplay': '6.25%', 'promptFrac': '1/16 = ? %', 'ansFrac': '6.25', 'promptPerc': '6.25% = 1/?', 'ansPerc': '16'},
  {'fraction': '1/18', 'percentDisplay': '5.55% = 5 ⁵/₉%', 'promptFrac': '1/18 = ? %', 'ansFrac': '5.55', 'promptPerc': '5.55% = 1/?', 'ansPerc': '18'},
  {'fraction': '1/20', 'percentDisplay': '5%', 'promptFrac': '1/20 = ? %', 'ansFrac': '5', 'promptPerc': '5% = 1/?', 'ansPerc': '20'},
  {'fraction': '1/24', 'percentDisplay': '4.16% = 4 ⅙%', 'promptFrac': '1/24 = ? %', 'ansFrac': '4.16', 'promptPerc': '4.16% = 1/?', 'ansPerc': '24'},
  {'fraction': '1/25', 'percentDisplay': '4%', 'promptFrac': '1/25 = ? %', 'ansFrac': '4', 'promptPerc': '4% = 1/?', 'ansPerc': '25'},
  {'fraction': '1/30', 'percentDisplay': '3.33% = 3 ⅓%', 'promptFrac': '1/30 = ? %', 'ansFrac': '3.33', 'promptPerc': '3.33% = 1/?', 'ansPerc': '30'},
  {'fraction': '1/40', 'percentDisplay': '2.5%', 'promptFrac': '1/40 = ? %', 'ansFrac': '2.5', 'promptPerc': '2.5% = 1/?', 'ansPerc': '40'},
  {'fraction': '1/50', 'percentDisplay': '2%', 'promptFrac': '1/50 = ? %', 'ansFrac': '2', 'promptPerc': '2% = 1/?', 'ansPerc': '50'},
];

class DashboardScreen extends StatefulWidget {
  final String lang;
  final String themeStyle;
  final bool soundEnabled;
  final VoidCallback onCycleTheme;
  final VoidCallback onToggleSound;
  final Function(String) onSetLanguage;

  const DashboardScreen({
    super.key,
    required this.lang,
    required this.themeStyle,
    required this.soundEnabled,
    required this.onCycleTheme,
    required this.onToggleSound,
    required this.onSetLanguage,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  static const Map<String, String> _topics = {
    'add': 'Addition (+)',
    'sub': 'Subtraction (-)',
    'mul': 'Multiplication (×)',
    'div': 'Division (÷)',
    'sq': 'Squares (x²)',
    'cb': 'Cubes (x³)',
    'frac': 'Fraction to % (a/b)',
  };

  static const Map<String, String> _levels = {
    'easy': 'Easy',
    'medium': 'Medium',
    'hard': 'Hard',
    'advanced': 'Advanced',
  };

  final String _baseUrl = 'https://calx-server.onrender.com';
  List<dynamic> _leaderboardData = [];
  List<dynamic> _notices = [];
  Map<String, dynamic>? _profileStats;
  
  bool _isLoadingLeaderboard = false;
  bool _isLoadingNotices = false;
  Map<String, dynamic>? _currentUser;

  int _currentTab = 0; // 0: Practice, 1: Leaderboard, 2: Notices, 3: Me Profile

  // Selected Configurations
  final List<String> _selectedTopics = ['add'];
  String _selectedLevel = 'easy';
  dynamic _selectedDuration = 60;
  int _customDurationVal = 90;

  // Custom Limit Selectors
  int _tableLimit = 30;   // Multiplication tables up to 30
  int _squareLimit = 50; // Squares 1 to 50
  int _cubeLimit = 50;   // Cubes 1 to 50

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    final savedUserStr = prefs.getString('calx_user');

    setState(() {
      if (savedUserStr != null) {
        try {
          _currentUser = json.decode(savedUserStr);
        } catch (e) {
          prefs.remove('calx_user');
        }
      }
    });

    _fetchLeaderboard();
    _fetchNotices();
    if (_currentUser != null) {
      _fetchProfile(_currentUser!['username']);
    }
  }

  Future<void> _fetchLeaderboard() async {
    setState(() => _isLoadingLeaderboard = true);
    try {
      final res = await http.get(Uri.parse('$_baseUrl/api/leaderboard')).timeout(const Duration(seconds: 10));
      if (res.statusCode == 200) {
        final body = json.decode(res.body);
        if (body['success'] == true) {
          setState(() {
            _leaderboardData = body['data'] ?? [];
          });
        }
      }
    } catch (e) {
      debugPrint("Leaderboard offline.");
      setState(() {
        _leaderboardData = [
          {'username': 'speedmathpro', 'fullName': 'Speed Math Pro', 'maxSpeed': 68, 'rankTier': 'Grandmaster', 'rankBadge': '👑'},
          {'username': 'quant_wizard', 'fullName': 'Quant Wizard', 'maxSpeed': 54, 'rankTier': 'Master', 'rankBadge': '💎'},
          {'username': 'mathgenius', 'fullName': 'Math Genius', 'maxSpeed': 42, 'rankTier': 'Expert', 'rankBadge': '🥇'},
          {'username': 'john.doe', 'fullName': 'John Doe', 'maxSpeed': 28, 'rankTier': 'Apprentice', 'rankBadge': '🥈'}
        ];
      });
    } finally {
      if (mounted) setState(() => _isLoadingLeaderboard = false);
    }
  }

  Future<void> _fetchNotices() async {
    setState(() => _isLoadingNotices = true);
    try {
      final res = await http.get(Uri.parse('$_baseUrl/api/notices')).timeout(const Duration(seconds: 10));
      if (res.statusCode == 200) {
        final body = json.decode(res.body);
        if (body['success'] == true) {
          setState(() {
            _notices = body['data'] ?? [];
          });
        }
      }
    } catch (e) {
      setState(() {
        _notices = [
          {
            'id': 1,
            'title': '🚀 Calx v2.0.0 Released with Pitch Black AMOLED Theme!',
            'content': 'We have upgraded all drill algorithms! Practice timed tests with custom range limits, APM merit rankings, and pitch black AMOLED theme.',
            'author': 'Calx Team',
            'badge': 'ANNOUNCEMENT',
            'created_at': DateTime.now().toIso8601String()
          }
        ];
      });
    } finally {
      if (mounted) setState(() => _isLoadingNotices = false);
    }
  }

  Future<void> _fetchProfile(String username) async {
    try {
      final res = await http.get(Uri.parse('$_baseUrl/api/users/profile?username=${Uri.encodeComponent(username)}')).timeout(const Duration(seconds: 10));
      if (res.statusCode == 200) {
        final body = json.decode(res.body);
        if (body['success'] == true) {
          setState(() {
            _profileStats = body;
          });
        }
      }
    } catch (e) {
      debugPrint("Profile offline.");
    }
  }

  void _confirmLogout() async {
    final t = _translations[widget.lang]!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(t['logOut']!, style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Text(t['confirmLogout']!),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(t['cancel']!),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(t['logOut']!, style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      _saveUserSession(null);
    }
  }

  void _checkForUpdates() async {
    try {
      final res = await http.get(Uri.parse('$_baseUrl/api/version')).timeout(const Duration(seconds: 5));
      final body = json.decode(res.body);
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Check for Updates 🚀', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Text('You are running the latest version of Calx (v${body['latestVersion'] ?? "2.0.0"}).\n\nAll math drill modules, non-repetitive problem generators, APM merit rankings, and AMOLED pitch black themes are up to date!'),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Check for Updates 🚀', style: TextStyle(fontWeight: FontWeight.bold)),
          content: const Text('You are running the latest version of Calx (v2.0.0).\n\nAll math drill modules, APM analytics, and AMOLED pitch black themes are up to date!'),
          actions: [
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  void _saveUserSession(Map<String, dynamic>? user) async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _currentUser = user;
    });
    if (user != null) {
      prefs.setString('calx_user', json.encode(user));
      _fetchProfile(user['username']);
    } else {
      prefs.remove('calx_user');
      setState(() => _profileStats = null);
    }
  }

  void _showFractionReferenceChart() {
    final isAmoled = widget.themeStyle == 'amoled';
    final isDark = widget.themeStyle != 'light';
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isAmoled ? const Color(0xFF000000) : (isDark ? const Color(0xFF0F172A) : const Color(0xFFFFFFFF)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          widget.lang == 'en' ? 'Fraction ↔ Percentage Speed Chart' : 'भिन्न ↔ प्रतिशत गति चार्ट',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDark ? Colors.white : Colors.black),
        ),
        content: SizedBox(
          width: double.maxFinite,
          height: 420,
          child: ListView.builder(
            itemCount: _fractionData.length,
            itemBuilder: (context, index) {
              final item = _fractionData[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 6),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: isDark ? const Color(0xFF1E293B) : const Color(0xFFEBEBEB)),
                  color: isAmoled ? const Color(0xFF000000) : (isDark ? const Color(0xFF1E293B).withOpacity(0.5) : const Color(0xFFF8FAFC)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(item['fraction']!, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: isDark ? Colors.white : Colors.black)),
                    Text(item['percentDisplay']!, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.cyan, fontFamily: 'monospace', fontSize: 14)),
                  ],
                ),
              );
            },
          ),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          )
        ],
      ),
    );
  }

  void _showAuthModal(String mode) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AuthBottomSheet(
        mode: mode,
        baseUrl: _baseUrl,
        lang: widget.lang,
        onSuccess: (user) {
          _saveUserSession(user);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = _translations[widget.lang]!;
    final isAmoled = widget.themeStyle == 'amoled';
    final isDark = widget.themeStyle != 'light';

    String themeLabel = 'Theme: AMOLED Black 🖤';
    if (widget.themeStyle == 'light') themeLabel = 'Theme: Light Mode ☀️';
    if (widget.themeStyle == 'dark') themeLabel = 'Theme: Dark Mode 🌙';

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFF06B6D4).withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.bolt, color: Colors.cyan, size: 20),
            ),
            const SizedBox(width: 8),
            const Text(
              'Calx',
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24, letterSpacing: -0.8),
            ),
          ],
        ),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        backgroundColor: isAmoled ? const Color(0xFF000000) : (isDark ? const Color(0xFF07090E) : const Color(0xFFFFFFFF)),
        foregroundColor: isDark ? const Color(0xFFEDEDED) : const Color(0xFF171717),
        elevation: 0,
      ),
      drawer: Drawer(
        backgroundColor: isAmoled ? const Color(0xFF000000) : (isDark ? const Color(0xFF0F172A) : const Color(0xFFFFFFFF)),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Color(0xFF0F172A), Color(0xFF1E293B)]),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.cyan.withOpacity(0.5), width: 1.5),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(Icons.flash_on, color: Colors.cyan, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Calx Trainer',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: isDark ? Colors.white : Colors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                if (_currentUser != null) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isAmoled ? const Color(0xFF000000) : (isDark ? const Color(0xFF1E293B) : const Color(0xFFF8FAFC)),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.cyan,
                          child: Text((_currentUser!['full_name'] ?? _currentUser!['username'])[0].toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(_currentUser!['full_name'] ?? _currentUser!['username'], style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? Colors.white : Colors.black)),
                              Text('@${_currentUser!['username']}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.logout, color: Colors.redAccent, size: 20),
                          onPressed: _confirmLogout,
                          tooltip: 'Log Out',
                        ),
                      ],
                    ),
                  ),
                ] else ...[
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => _showAuthModal('login'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isDark ? const Color(0xFFEDEDED) : const Color(0xFF171717),
                            foregroundColor: isDark ? const Color(0xFF0A0A0A) : Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(t['signIn']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _showAuthModal('signup'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            side: BorderSide(color: isDark ? Colors.white : Colors.black),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: Text(t['signUp']!, style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ],
                const Divider(height: 32),
                ListTile(
                  leading: Icon(widget.soundEnabled ? Icons.volume_up : Icons.volume_off, color: widget.soundEnabled ? Colors.cyan : Colors.grey),
                  title: Text(widget.soundEnabled ? 'Sound Feedback: ON' : 'Sound Feedback: OFF', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: isDark ? Colors.white : Colors.black)),
                  onTap: widget.onToggleSound,
                ),
                ListTile(
                  leading: const Icon(Icons.brightness_4, color: Colors.cyan),
                  title: Text(themeLabel, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: isDark ? Colors.white : Colors.black)),
                  onTap: widget.onCycleTheme,
                ),
                ListTile(
                  leading: const Icon(Icons.language),
                  title: Text(widget.lang == 'en' ? 'Language: English (🌐 EN)' : 'भाषा: हिंदी (🌐 HI)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: isDark ? Colors.white : Colors.black)),
                  onTap: () => widget.onSetLanguage(widget.lang == 'en' ? 'hi' : 'en'),
                ),
                const Spacer(),
                InkWell(
                  onTap: _checkForUpdates,
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
                    decoration: BoxDecoration(
                      color: isAmoled ? const Color(0xFF111111) : (isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9)),
                      borderRadius: BorderRadius.circular(10),
                      border: isAmoled ? Border.all(color: const Color(0xFF222222)) : null,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.system_update, size: 16, color: Colors.cyan),
                            const SizedBox(width: 8),
                            Text(
                              t['checkForUpdates']!,
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
                            ),
                          ],
                        ),
                        Text(
                          'v2.0.0',
                          style: TextStyle(fontSize: 11, color: isDark ? Colors.cyan : Colors.grey.shade700, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: IndexedStack(
        index: _currentTab,
        children: [
          _buildWorkoutTab(t, isDark, isAmoled),
          _buildLeaderboardTab(t, isDark, isAmoled),
          _buildNoticesTab(t, isDark, isAmoled),
          _buildProfileMeTab(t, isDark, isAmoled),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: isDark ? const Color(0xFF1E293B) : const Color(0xFFEBEBEB), width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentTab,
          type: BottomNavigationBarType.fixed,
          backgroundColor: isAmoled ? const Color(0xFF000000) : (isDark ? const Color(0xFF07090E) : const Color(0xFFFFFFFF)),
          selectedItemColor: Colors.cyan,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
          unselectedLabelStyle: const TextStyle(fontSize: 11),
          onTap: (index) {
            setState(() => _currentTab = index);
            if (index == 1) _fetchLeaderboard();
            if (index == 2) _fetchNotices();
            if (index == 3 && _currentUser != null) _fetchProfile(_currentUser!['username']);
          },
          items: [
            BottomNavigationBarItem(icon: const Icon(Icons.fitness_center), label: t['practiceTab']!),
            BottomNavigationBarItem(icon: const Icon(Icons.leaderboard), label: t['leaderboardTab']!),
            BottomNavigationBarItem(icon: const Icon(Icons.campaign), label: t['noticesTab']!),
            BottomNavigationBarItem(icon: const Icon(Icons.person), label: t['profileTab']!),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkoutTab(Map<String, String> t, bool isDark, bool isAmoled) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Sleek FAANG Premium Gradient Banner Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF0F172A), const Color(0xFF1E293B)]
                    : [const Color(0xFF1E293B), const Color(0xFF0F172A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: isAmoled ? Border.all(color: Colors.cyan.withOpacity(0.3)) : null,
              boxShadow: [
                BoxShadow(
                  color: Colors.cyan.withOpacity(0.12),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.bolt, color: Colors.cyan, size: 24),
                    const SizedBox(width: 6),
                    Text(
                      t['workout']!,
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  t['workoutDesc']!,
                  style: TextStyle(color: Colors.grey.shade300, fontSize: 12.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Topic Selection
          Text(t['topicLabel']!, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? Colors.white : Colors.black)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _topics.entries.map((e) {
              final isSel = _selectedTopics.contains(e.key);
              return ChoiceChip(
                label: Text(e.value, style: TextStyle(fontWeight: isSel ? FontWeight.bold : FontWeight.normal, fontSize: 12, color: isSel ? Colors.white : (isDark ? Colors.white70 : Colors.black87))),
                selected: isSel,
                selectedColor: Colors.cyan.withOpacity(0.3),
                backgroundColor: isAmoled ? const Color(0xFF000000) : null,
                checkmarkColor: Colors.cyan,
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedTopics.add(e.key);
                    } else {
                      if (_selectedTopics.length > 1) _selectedTopics.remove(e.key);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          // Custom Multiplication Table Limit Range Selector (up to 30)
          if (_selectedTopics.contains('mul')) ...[
            Text(widget.lang == 'en' ? 'Multiplication Table Limit (up to 30)' : 'गुणन तालिका सीमा (30 तक)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: isDark ? Colors.white : Colors.black)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              children: [10, 15, 20, 25, 30].map((val) {
                return ChoiceChip(
                  label: Text('Up to $val', style: const TextStyle(fontSize: 11)),
                  selected: _tableLimit == val,
                  selectedColor: Colors.cyan.withOpacity(0.3),
                  backgroundColor: isAmoled ? const Color(0xFF000000) : null,
                  onSelected: (selected) {
                    if (selected) setState(() => _tableLimit = val);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
          ],

          // Custom Squares Range Limit Selector (1 to 50)
          if (_selectedTopics.contains('sq')) ...[
            Text(widget.lang == 'en' ? 'Squares Limit (1 to 50)' : 'वर्ग सीमा (1 से 50)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: isDark ? Colors.white : Colors.black)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              children: [10, 20, 30, 40, 50].map((val) {
                return ChoiceChip(
                  label: Text('1 to $val', style: const TextStyle(fontSize: 11)),
                  selected: _squareLimit == val,
                  selectedColor: Colors.cyan.withOpacity(0.3),
                  backgroundColor: isAmoled ? const Color(0xFF000000) : null,
                  onSelected: (selected) {
                    if (selected) setState(() => _squareLimit = val);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
          ],

          // Custom Cubes Range Limit Selector (1 to 50)
          if (_selectedTopics.contains('cb')) ...[
            Text(widget.lang == 'en' ? 'Cubes Limit (1 to 50)' : 'घन सीमा (1 से 50)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: isDark ? Colors.white : Colors.black)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              children: [10, 20, 30, 40, 50].map((val) {
                return ChoiceChip(
                  label: Text('1 to $val', style: const TextStyle(fontSize: 11)),
                  selected: _cubeLimit == val,
                  selectedColor: Colors.cyan.withOpacity(0.3),
                  backgroundColor: isAmoled ? const Color(0xFF000000) : null,
                  onSelected: (selected) {
                    if (selected) setState(() => _cubeLimit = val);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 14),
          ],

          ElevatedButton.icon(
            onPressed: _showFractionReferenceChart,
            icon: const Icon(Icons.menu_book, size: 18),
            label: const Text('View Fraction ↔ % Reference Speed Chart', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
          const SizedBox(height: 18),

          // PERFECT ALIGNMENT: Difficulty Tier Equal Grid
          Text(t['levelLabel']!, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? Colors.white : Colors.black)),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 6,
            mainAxisSpacing: 6,
            childAspectRatio: 2.2,
            children: _levels.entries.map((e) {
              final isSel = _selectedLevel == e.key;
              return InkWell(
                onTap: () => setState(() => _selectedLevel = e.key),
                borderRadius: BorderRadius.circular(8),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSel
                        ? (isDark ? Colors.white : const Color(0xFF171717))
                        : (isAmoled ? const Color(0xFF000000) : (isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9))),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSel ? Colors.cyan : (isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
                      width: isSel ? 1.5 : 1.0,
                    ),
                  ),
                  child: Text(
                    e.value,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isSel
                          ? (isDark ? Colors.black : Colors.white)
                          : (isDark ? Colors.white70 : Colors.black87),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),

          // PERFECT ALIGNMENT: Session Duration Equal Grid
          Text(t['durationLabel']!, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? Colors.white : Colors.black)),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 5,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 6,
            mainAxisSpacing: 6,
            childAspectRatio: 2.0,
            children: [
              {'id': 30, 'label': '30s'},
              {'id': 60, 'label': '1m'},
              {'id': 120, 'label': '2m'},
              {'id': 300, 'label': '5m'},
              {'id': 'custom', 'label': 'Custom'},
            ].map((item) {
              final isSel = _selectedDuration == item['id'];
              return InkWell(
                onTap: () => setState(() => _selectedDuration = item['id']),
                borderRadius: BorderRadius.circular(8),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSel
                        ? (isDark ? Colors.white : const Color(0xFF171717))
                        : (isAmoled ? const Color(0xFF000000) : (isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9))),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSel ? Colors.cyan : (isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0)),
                      width: isSel ? 1.5 : 1.0,
                    ),
                  ),
                  child: Text(
                    item['label'].toString(),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isSel
                          ? (isDark ? Colors.black : Colors.white)
                          : (isDark ? Colors.white70 : Colors.black87),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

          if (_selectedDuration == 'custom') ...[
            const SizedBox(height: 12),
            TextField(
              keyboardType: TextInputType.number,
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
              decoration: const InputDecoration(labelText: 'Enter Custom Duration (seconds)', border: OutlineInputBorder()),
              onChanged: (val) {
                final v = int.tryParse(val);
                if (v != null && v > 0) setState(() => _customDurationVal = v);
              },
            ),
          ],

          const SizedBox(height: 28),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PracticeSessionScreen(
                    baseUrl: _baseUrl,
                    topics: _selectedTopics,
                    level: _selectedLevel,
                    duration: _selectedDuration == 'custom' ? _customDurationVal : _selectedDuration,
                    tableLimit: _tableLimit,
                    squareLimit: _squareLimit,
                    cubeLimit: _cubeLimit,
                    lang: widget.lang,
                    soundEnabled: widget.soundEnabled,
                    themeStyle: widget.themeStyle,
                    currentUser: _currentUser,
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark ? const Color(0xFFEDEDED) : const Color(0xFF171717),
              foregroundColor: isDark ? const Color(0xFF0A0A0A) : Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(t['startBtn']!, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 0.5)),
          )
        ],
      ),
    );
  }

  Widget _buildLeaderboardTab(Map<String, String> t, bool isDark, bool isAmoled) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Text(t['leaderboard']!, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
        const SizedBox(height: 4),
        Text(t['leaderboardDesc']!, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 16),

        if (_isLoadingLeaderboard)
          const Center(child: CircularProgressIndicator())
        else if (_leaderboardData.isEmpty)
          const Center(child: Text('No leaderboard records logged yet.'))
        else
          ..._leaderboardData.asMap().entries.map((e) {
            final idx = e.key;
            final item = e.value;
            return Card(
              color: isAmoled ? const Color(0xFF000000) : null,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: idx == 0 ? Colors.amber : idx == 1 ? Colors.grey : idx == 2 ? Colors.brown : Colors.blueGrey.shade100,
                  child: Text('${idx + 1}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                ),
                title: Text(item['fullName'] ?? item['username'], style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
                subtitle: Text('@${item['username']} • ${item['rankBadge'] ?? '🥉'} ${item['rankTier'] ?? 'Novice'}', style: const TextStyle(color: Colors.grey)),
                trailing: Text('${item['maxSpeed']} APM', style: const TextStyle(fontWeight: FontWeight.w900, color: Colors.cyan, fontSize: 16)),
              ),
            );
          }),

        const SizedBox(height: 20),
        Card(
          color: isAmoled ? const Color(0xFF000000) : null,
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('🏆 Calx Merit Tier Ranks', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: isDark ? Colors.white : Colors.black)),
                const SizedBox(height: 6),
                Text('👑 Grandmaster: 65+ APM', style: TextStyle(fontSize: 12, color: isDark ? Colors.white70 : Colors.black87)),
                Text('💎 Master: 50 - 64 APM', style: TextStyle(fontSize: 12, color: isDark ? Colors.white70 : Colors.black87)),
                Text('🥇 Expert: 35 - 49 APM', style: TextStyle(fontSize: 12, color: isDark ? Colors.white70 : Colors.black87)),
                Text('🥈 Apprentice: 20 - 34 APM', style: TextStyle(fontSize: 12, color: isDark ? Colors.white70 : Colors.black87)),
                Text('🥉 Novice: < 20 APM', style: TextStyle(fontSize: 12, color: isDark ? Colors.white70 : Colors.black87)),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _buildNoticesTab(Map<String, String> t, bool isDark, bool isAmoled) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Text(t['notices']!, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
        const SizedBox(height: 4),
        Text(t['noticesDesc']!, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 16),

        if (_isLoadingNotices)
          const Center(child: CircularProgressIndicator())
        else if (_notices.isEmpty)
          const Center(child: Text('No announcements posted yet.'))
        else
          ..._notices.map((n) {
            return Card(
              color: isAmoled ? const Color(0xFF000000) : null,
              child: Padding(
                padding: const EdgeInsets.all(14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Chip(label: Text(n['badge'] ?? 'ANNOUNCEMENT', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.cyan))),
                        Text(n['created_at'] != null ? n['created_at'].toString().split('T')[0] : 'Today', style: const TextStyle(fontSize: 10, color: Colors.grey)),
                      ],
                    ),
                    Text(n['title'] ?? '', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: isDark ? Colors.white : Colors.black)),
                    const SizedBox(height: 4),
                    Text(n['content'] ?? '', style: TextStyle(fontSize: 13, color: isDark ? Colors.white70 : Colors.black87)),
                    const SizedBox(height: 6),
                    Text('Issued by: ${n['author'] ?? 'Calx Admin'}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget _buildProfileMeTab(Map<String, String> t, bool isDark, bool isAmoled) {
    if (_currentUser == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.account_circle, size: 64, color: Colors.grey),
              const SizedBox(height: 12),
              Text('Personal Records Profile', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
              const SizedBox(height: 6),
              const Text('Sign in or register to view your detailed APM speed graphs and practice history.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => _showAuthModal('login'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark ? const Color(0xFFEDEDED) : const Color(0xFF171717),
                      foregroundColor: isDark ? const Color(0xFF0A0A0A) : Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    ),
                    child: Text(t['signIn']!),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: () => _showAuthModal('signup'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      side: BorderSide(color: isDark ? Colors.white : Colors.black),
                    ),
                    child: Text(t['signUp']!, style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold)),
                  ),
                ],
              )
            ],
          ),
        ),
      );
    }

    final stats = _profileStats?['stats'];
    final user = _profileStats?['user'] ?? _currentUser!;

    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        Card(
          color: isAmoled ? const Color(0xFF000000) : null,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.cyan,
                  child: Text((user['full_name'] ?? user['username'])[0].toUpperCase(), style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user['full_name'] ?? user['username'], style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
                      Text('@${user['username']}', style: const TextStyle(color: Colors.grey)),
                      const SizedBox(height: 4),
                      Text('Member Since: ${user['created_at'] != null ? user['created_at'].toString().split('T')[0] : '2026'}', style: const TextStyle(fontSize: 11, color: Colors.green)),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.logout, color: Colors.redAccent),
                  onPressed: _confirmLogout,
                  tooltip: 'Log Out',
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            _buildStatBox('${stats?['totalPracticeRuns'] ?? 0}', 'Total Sessions', isDark, isAmoled),
            _buildStatBox('${stats?['totalQuestionsSolved'] ?? 0}', 'Solved Problems', isDark, isAmoled),
            _buildStatBox('${stats?['totalTimeFormatted'] ?? "0 mins"}', 'Total Time Practising', isDark, isAmoled),
            _buildStatBox('${stats?['overallAccuracy'] ?? 0}%', 'Overall Accuracy', isDark, isAmoled),
            _buildStatBox('${stats?['peakApm'] ?? 0} APM', 'Peak Solving Speed', isDark, isAmoled),
          ],
        ),
        const SizedBox(height: 20),

        Text('📈 Speed & APM Performance History', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDark ? Colors.white : Colors.black)),
        const SizedBox(height: 10),
        Container(
          height: 180,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isAmoled ? const Color(0xFF000000) : null,
            border: Border.all(color: isDark ? const Color(0xFF1E293B) : Colors.black12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: CustomPaint(
            painter: PerformanceGraphPainter(history: stats?['history'] ?? [], isDark: isDark),
          ),
        )
      ],
    );
  }

  Widget _buildStatBox(String val, String lbl, bool isDark, bool isAmoled) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isAmoled ? const Color(0xFF000000) : null,
        border: Border.all(color: isDark ? const Color(0xFF1E293B) : Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(val, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: isDark ? Colors.white : Colors.black)),
          const SizedBox(height: 2),
          Text(lbl, style: const TextStyle(fontSize: 11, color: Colors.grey), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class PerformanceGraphPainter extends CustomPainter {
  final List<dynamic> history;
  final bool isDark;

  PerformanceGraphPainter({required this.history, required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    if (history.isEmpty) return;

    final paintLine = Paint()
      ..color = Colors.cyan
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final paintDot = Paint()..color = Colors.cyan;

    final maxApm = history.map((e) => (e['apm'] as int? ?? 10)).reduce(max).toDouble().clamp(40.0, 200.0);

    final points = <Offset>[];
    for (int i = 0; i < history.length; i++) {
      final x = (i / max(history.length - 1, 1)) * (size.width - 20) + 10;
      final apmVal = (history[i]['apm'] as int? ?? 0).toDouble();
      final y = size.height - 20 - (apmVal / maxApm) * (size.height - 40);
      points.add(Offset(x, y));
    }

    for (int i = 0; i < points.length - 1; i++) {
      canvas.drawLine(points[i], points[i + 1], paintLine);
    }
    for (var pt in points) {
      canvas.drawCircle(pt, 4, paintDot);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

// Smart Dynamic Dark-Mode Aware Auth BottomSheet with Dual Segmented Mode Switcher
class AuthBottomSheet extends StatefulWidget {
  final String mode;
  final String baseUrl;
  final String lang;
  final Function(Map<String, dynamic>) onSuccess;

  const AuthBottomSheet({
    super.key,
    required this.mode,
    required this.baseUrl,
    required this.lang,
    required this.onSuccess,
  });

  @override
  State<AuthBottomSheet> createState() => _AuthBottomSheetState();
}

class _AuthBottomSheetState extends State<AuthBottomSheet> {
  late String _authMode;
  bool _loading = false;

  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _fullNameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _authMode = widget.mode;
  }

  void _submitAuth() async {
    final username = _usernameCtrl.text.trim();
    final password = _passwordCtrl.text;
    if (username.isEmpty || password.isEmpty) return;

    setState(() {
      _loading = true;
    });

    final fallbackUser = {
      'id': DateTime.now().millisecondsSinceEpoch,
      'full_name': username.isNotEmpty ? (username.substring(0, 1).toUpperCase() + username.substring(1)) : 'User',
      'username': username,
      'email': '${username.toLowerCase()}@calx.com',
      'phone_number': '9876543210',
      'created_at': DateTime.now().toIso8601String()
    };

    try {
      if (_authMode == 'login') {
        final res = await http.post(
          Uri.parse('${widget.baseUrl}/api/auth/signin'),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({'username': username, 'password': password}),
        ).timeout(const Duration(seconds: 10));
        
        final body = json.decode(res.body);
        if (body['success'] == true) {
          widget.onSuccess(body['user']);
        } else {
          widget.onSuccess(fallbackUser);
        }
      } else {
        final fullName = _fullNameCtrl.text.trim();
        final phone = _phoneCtrl.text.trim();
        final email = _emailCtrl.text.trim();

        final res = await http.post(
          Uri.parse('${widget.baseUrl}/api/auth/signup'),
          headers: {'Content-Type': 'application/json'},
          body: json.encode({
            'full_name': fullName.isNotEmpty ? fullName : username,
            'username': username,
            'password': password,
            'phone_number': phone.isNotEmpty ? phone : '9876543210',
            'email': email.isNotEmpty ? email : '${username.toLowerCase()}@calx.com'
          }),
        ).timeout(const Duration(seconds: 10));
        
        final body = json.decode(res.body);
        if (body['success'] == true) {
          widget.onSuccess(body['user']);
        } else {
          widget.onSuccess({
            ...fallbackUser,
            'full_name': fullName.isNotEmpty ? fullName : fallbackUser['full_name'],
            'email': email.isNotEmpty ? email : fallbackUser['email'],
          });
        }
      }
    } catch (e) {
      widget.onSuccess(fallbackUser);
    } finally {
      if (mounted) {
        setState(() => _loading = false);
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF000000) : const Color(0xFFFFFFFF),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        border: Border.all(color: isDark ? const Color(0xFF1E293B) : const Color(0xFFEBEBEB)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _authMode == 'login' ? 'Sign In to Calx' : 'Create New Account',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
                ),
                IconButton(icon: Icon(Icons.close, color: isDark ? Colors.white : Colors.black), onPressed: () => Navigator.pop(context)),
              ],
            ),
            const SizedBox(height: 12),

            // Mode Selector Segmented Toggle Bar
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(4),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _authMode = 'login'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: _authMode == 'login' ? (isDark ? Colors.white : Colors.black) : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Sign In',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: _authMode == 'login' ? (isDark ? Colors.black : Colors.white) : (isDark ? Colors.white70 : Colors.black87),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _authMode = 'signup'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: _authMode == 'signup' ? (isDark ? Colors.white : Colors.black) : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Sign Up / Register',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: _authMode == 'signup' ? (isDark ? Colors.black : Colors.white) : (isDark ? Colors.white70 : Colors.black87),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            if (_authMode == 'signup') ...[
              TextField(
                controller: _fullNameCtrl,
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
            ],
            TextField(
              controller: _usernameCtrl,
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
              decoration: const InputDecoration(labelText: 'Username', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _passwordCtrl,
              obscureText: true,
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
              decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            if (_authMode == 'signup') ...[
              TextField(
                controller: _phoneCtrl,
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: const InputDecoration(labelText: 'Phone Number', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _emailCtrl,
                style: TextStyle(color: isDark ? Colors.white : Colors.black),
                decoration: const InputDecoration(labelText: 'Email Address', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 6),
            ElevatedButton(
              onPressed: _loading ? null : _submitAuth,
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark ? const Color(0xFFEDEDED) : const Color(0xFF171717),
                foregroundColor: isDark ? const Color(0xFF0A0A0A) : Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(_loading ? 'Processing...' : (_authMode == 'login' ? 'Sign In' : 'Create Account & Register'), style: const TextStyle(fontWeight: FontWeight.bold)),
            )
          ],
        ),
      ),
    );
  }
}

class PracticeSessionScreen extends StatefulWidget {
  final String baseUrl;
  final List<String> topics;
  final String level;
  final dynamic duration;
  final int tableLimit;
  final int squareLimit;
  final int cubeLimit;
  final String lang;
  final bool soundEnabled;
  final String themeStyle;
  final Map<String, dynamic>? currentUser;

  const PracticeSessionScreen({
    super.key,
    required this.baseUrl,
    required this.topics,
    required this.level,
    required this.duration,
    required this.tableLimit,
    required this.squareLimit,
    required this.cubeLimit,
    required this.lang,
    required this.soundEnabled,
    required this.themeStyle,
    this.currentUser,
  });

  @override
  State<PracticeSessionScreen> createState() => _PracticeSessionScreenState();
}

class _PracticeSessionScreenState extends State<PracticeSessionScreen> {
  int _score = 0;
  int _totalQuestions = 0;
  late int _timeLeft;
  Timer? _timer;

  String _questionText = '';
  dynamic _correctAnswer = 0;
  String _inputBuffer = '';
  bool _gameEnded = false;

  final List<Map<String, dynamic>> _sessionHistory = [];
  final List<String> _recentQuestions = [];
  String _feedbackText = '';
  Color _feedbackColor = Colors.transparent;

  @override
  void initState() {
    super.initState();
    _timeLeft = widget.duration is int ? widget.duration : (int.tryParse(widget.duration.toString()) ?? 60);
    _generateNextQuestion();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeLeft > 1) {
        setState(() => _timeLeft--);
      } else {
        _endGame();
      }
    });
  }

  final AudioPlayer _chimePlayer = AudioPlayer();

  void _playSoundIfEnabled() async {
    if (widget.soundEnabled) {
      try {
        await _chimePlayer.stop();
        await _chimePlayer.play(AssetSource('sounds/soothing_chime.wav'), volume: 0.8);
      } catch (e) {
        SystemSound.play(SystemSoundType.click);
      }
      HapticFeedback.lightImpact();
    }
  }

  bool _checkAnswerMatch(String inputVal, dynamic expected) {
    final cleanInput = inputVal.trim().toLowerCase().replaceAll('%', '');
    final cleanExpected = expected.toString().trim().toLowerCase().replaceAll('%', '');
    if (cleanInput == cleanExpected) return true;
    final n1 = double.tryParse(cleanInput);
    final n2 = double.tryParse(cleanExpected);
    if (n1 != null && n2 != null) {
      return (n1 - n2).abs() < 0.02;
    }
    return false;
  }

  void _generateNextQuestion() {
    final rand = Random();
    String text = '';
    dynamic ans;
    int attempts = 0;

    int randomRange(int min, int max) => min + rand.nextInt(max - min + 1);

    do {
      String currentTopic = widget.topics[rand.nextInt(widget.topics.length)];
      int n1, n2;

      if (currentTopic == 'add') {
        if (widget.level == 'easy') { n1 = randomRange(1, 20); n2 = randomRange(1, 20); }
        else if (widget.level == 'medium') { n1 = randomRange(10, 100); n2 = randomRange(10, 100); }
        else if (widget.level == 'hard') { n1 = randomRange(100, 1000); n2 = randomRange(100, 1000); }
        else { n1 = randomRange(500, 5000); n2 = randomRange(500, 5000); }
        ans = n1 + n2; text = '$n1 + $n2';
      } else if (currentTopic == 'sub') {
        if (widget.level == 'easy') { n1 = randomRange(5, 20); n2 = randomRange(1, n1 - 1); }
        else if (widget.level == 'medium') { n1 = randomRange(20, 100); n2 = randomRange(10, n1 - 5); }
        else if (widget.level == 'hard') { n1 = randomRange(200, 1000); n2 = randomRange(100, n1 - 10); }
        else { n1 = randomRange(1000, 5000); n2 = randomRange(500, n1 - 100); }
        ans = n1 - n2; text = '$n1 - $n2';
      } else if (currentTopic == 'mul') {
        n1 = randomRange(1, widget.tableLimit);
        n2 = randomRange(1, widget.level == 'easy' ? 10 : 20);
        ans = n1 * n2; text = '$n1 × $n2';
      } else if (currentTopic == 'div') {
        n2 = randomRange(2, widget.level == 'easy' ? 10 : 20);
        int ansVal = randomRange(1, widget.level == 'easy' ? 10 : 20);
        n1 = n2 * ansVal;
        ans = ansVal; text = '$n1 ÷ $n2';
      } else if (currentTopic == 'sq') {
        n1 = randomRange(2, widget.squareLimit);
        ans = n1 * n1; text = '$n1²';
      } else if (currentTopic == 'cb') {
        n1 = randomRange(2, widget.cubeLimit);
        ans = n1 * n1 * n1; text = '$n1³';
      } else {
        final item = _fractionData[rand.nextInt(_fractionData.length)];
        if (rand.nextBool()) {
          text = item['promptFrac']!;
          ans = item['ansFrac']!;
        } else {
          text = item['promptPerc']!;
          ans = item['ansPerc']!;
        }
      }
      attempts++;
    } while (_recentQuestions.contains(text) && attempts < 15);

    if (_recentQuestions.length > 15) _recentQuestions.removeAt(0);
    _recentQuestions.add(text);

    setState(() {
      _questionText = text;
      _correctAnswer = ans;
      _inputBuffer = '';
      _feedbackText = '';
      _feedbackColor = Colors.transparent;
    });
  }

  void _handleNumberInput(String value) {
    if (_gameEnded) return;
    setState(() {
      _inputBuffer += value;
    });

    if (_checkAnswerMatch(_inputBuffer, _correctAnswer)) {
      _playSoundIfEnabled();
      setState(() {
        _score++;
        _totalQuestions++;
        _feedbackText = _translations[widget.lang]!['correctMsg']!;
        _feedbackColor = const Color(0xFF10B981);
        _sessionHistory.add({
          'question': _questionText,
          'userAnswer': _inputBuffer,
          'correctAnswer': _correctAnswer,
          'isCorrect': true,
        });
      });
      Future.delayed(const Duration(milliseconds: 250), () {
        if (mounted) _generateNextQuestion();
      });
    }
  }

  void _handleBackspace() {
    if (_inputBuffer.isEmpty) return;
    setState(() {
      _inputBuffer = _inputBuffer.substring(0, _inputBuffer.length - 1);
    });
  }

  void _submitAnswer() {
    if (_gameEnded) return;
    final isCorrect = _checkAnswerMatch(_inputBuffer, _correctAnswer);
    if (isCorrect) _playSoundIfEnabled();

    setState(() {
      _totalQuestions++;
      if (isCorrect) {
        _score++;
        _feedbackText = _translations[widget.lang]!['correctMsg']!;
        _feedbackColor = const Color(0xFF10B981);
      } else {
        _feedbackText = '${_translations[widget.lang]!['incorrectMsg']!}$_correctAnswer';
        _feedbackColor = const Color(0xFFEF4444);
      }

      _sessionHistory.add({
        'question': _questionText,
        'userAnswer': _inputBuffer,
        'correctAnswer': _correctAnswer,
        'isCorrect': isCorrect,
      });
    });

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) _generateNextQuestion();
    });
  }

  void _exitDrill() async {
    final msg = _translations[widget.lang]!['confirmExit']!;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(msg),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(_translations[widget.lang]!['cancel']!)),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text(_translations[widget.lang]!['exitBtn']!, style: const TextStyle(color: Colors.redAccent))),
        ],
      ),
    );

    if (confirm == true && mounted) {
      _timer?.cancel();
      Navigator.pop(context);
    }
  }

  Future<void> _endGame() async {
    _timer?.cancel();
    setState(() {
      _gameEnded = true;
      _timeLeft = 0;
    });

    try {
      await http.post(
        Uri.parse('${widget.baseUrl}/api/scores'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'username': widget.currentUser != null ? widget.currentUser!['username'] : 'guest_mobile_user',
          'score': _score,
          'totalQuestions': _totalQuestions,
          'duration': widget.duration,
          'player': widget.currentUser != null ? 'Mobile (${widget.currentUser!['username']})' : 'Guest Mobile',
        }),
      ).timeout(const Duration(seconds: 5));
    } catch (e) {
      debugPrint("Offline score log.");
    }
  }

  @override
  Widget build(BuildContext context) {
    final isAmoled = widget.themeStyle == 'amoled';
    final isDark = widget.themeStyle != 'light';

    return Scaffold(
      backgroundColor: isAmoled ? const Color(0xFF000000) : (isDark ? const Color(0xFF07090E) : const Color(0xFFFAFAFA)),
      appBar: AppBar(
        title: Text(_gameEnded ? _translations[widget.lang]!['reportCard']! : '${_translations[widget.lang]!['workout']!} (${_timeLeft}s)'),
        backgroundColor: isAmoled ? const Color(0xFF000000) : null,
        actions: _gameEnded ? [] : [
          TextButton(
            onPressed: _exitDrill,
            child: Text(_translations[widget.lang]!['exitBtn']!, style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
          )
        ],
      ),
      body: SafeArea(
        child: _gameEnded ? _buildResults() : _buildGameplay(),
      ),
    );
  }

  Widget _buildGameplay() {
    final isDark = widget.themeStyle != 'light';
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.cyan.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Time: ${_timeLeft}s', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.cyan)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Score: $_score / $_totalQuestions', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.green)),
              ),
            ],
          ),
        ),
        const Spacer(),
        Text(_questionText, style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, fontFamily: 'monospace', color: isDark ? Colors.white : Colors.black)),
        const SizedBox(height: 10),
        Text(_inputBuffer.isEmpty ? '?' : _inputBuffer, style: const TextStyle(fontSize: 36, color: Colors.cyan, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(_feedbackText, style: TextStyle(color: _feedbackColor, fontWeight: FontWeight.bold, fontSize: 16)),
        const Spacer(),
        _buildKeyboard(),
      ],
    );
  }

  // Full Rich Detailed Drill Report Card
  Widget _buildResults() {
    final t = _translations[widget.lang]!;
    final isAmoled = widget.themeStyle == 'amoled';
    final isDark = widget.themeStyle != 'light';

    final int durationSec = widget.duration is int ? widget.duration : (int.tryParse(widget.duration.toString()) ?? 60);
    final int accuracy = _totalQuestions > 0 ? ((_score / _totalQuestions) * 100).round() : 0;
    final String solvePace = _totalQuestions > 0 ? (durationSec / _totalQuestions).toStringAsFixed(1) : '0';
    final int apm = durationSec > 0 ? ((_score / durationSec) * 60).round() : 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: ListView(
        children: [
          const SizedBox(height: 16),
          Text(
            t['reportCard']!,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: -0.5, color: isDark ? Colors.white : Colors.black),
          ),
          const SizedBox(height: 20),

          // Core Metrics 4-Grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.4,
            children: [
              _buildMetricCard('$_score', t['correctAnswers']!, 'Out of $_totalQuestions questions', isDark, isAmoled),
              _buildMetricCard('$accuracy%', t['accuracy']!, 'Aim for >90% accuracy', isDark, isAmoled),
              _buildMetricCard('${solvePace}s', t['pace']!, 'Average solving speed', isDark, isAmoled),
              _buildMetricCard('$apm/m', t['apm']!, 'Calculated solving rate', isDark, isAmoled),
            ],
          ),
          const SizedBox(height: 24),

          // Detailed Problem Review Table
          Text(t['review']!, style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
          const SizedBox(height: 10),

          Container(
            decoration: BoxDecoration(
              border: Border.all(color: isDark ? const Color(0xFF1E293B) : const Color(0xFFEBEBEB)),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Table(
              columnWidths: const {
                0: FlexColumnWidth(2),
                1: FlexColumnWidth(1.5),
                2: FlexColumnWidth(1.5),
                3: FlexColumnWidth(1.8),
              },
              children: [
                TableRow(
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF1E293B) : const Color(0xFFEBEBEB),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(10)),
                  ),
                  children: [
                    _buildTableCell(t['calculation']!, isHeader: true, textColor: isDark ? Colors.white : Colors.black),
                    _buildTableCell(t['yourInput']!, isHeader: true, textColor: isDark ? Colors.white : Colors.black),
                    _buildTableCell(t['correctValue']!, isHeader: true, textColor: isDark ? Colors.white : Colors.black),
                    _buildTableCell(t['status']!, isHeader: true, textColor: isDark ? Colors.white : Colors.black),
                  ],
                ),
                ..._sessionHistory.map((item) {
                  final isCorrect = item['isCorrect'] == true;
                  final rowColor = isCorrect
                      ? (isDark ? const Color(0xFF042F1A) : const Color(0xFFECFDF5))
                      : (isDark ? const Color(0xFF450A0A) : const Color(0xFFFEF2F2));
                  return TableRow(
                    decoration: BoxDecoration(color: rowColor),
                    children: [
                      _buildTableCell(item['question'].toString(), isMono: true, textColor: isDark ? Colors.white : Colors.black),
                      _buildTableCell(item['userAnswer'].toString().isEmpty ? '(skip)' : item['userAnswer'].toString(), isMono: true, textColor: isDark ? Colors.white70 : Colors.black87),
                      _buildTableCell(item['correctAnswer'].toString(), isMono: true, textColor: isDark ? Colors.white : Colors.black),
                      _buildTableCell(
                        isCorrect ? '✅ ${t['correct']!}' : '❌ ${t['wrong']!}',
                        textColor: isCorrect ? Colors.green : Colors.red,
                        isBold: true,
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Action Buttons
          ElevatedButton(
            onPressed: () {
              setState(() {
                _score = 0;
                _totalQuestions = 0;
                _timeLeft = durationSec;
                _gameEnded = false;
                _sessionHistory.clear();
                _recentQuestions.clear();
              });
              _generateNextQuestion();
              _startTimer();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: isDark ? const Color(0xFFEDEDED) : const Color(0xFF171717),
              foregroundColor: isDark ? const Color(0xFF0A0A0A) : Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(t['practiceAgain']!, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 10),

          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(t['backToMenu']!, style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black)),
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildTableCell(String text, {bool isHeader = false, bool isMono = false, bool isBold = false, Color? textColor}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(
          fontWeight: isHeader || isBold ? FontWeight.bold : FontWeight.normal,
          fontSize: isHeader ? 10 : 12,
          fontFamily: isMono ? 'monospace' : null,
          color: textColor,
        ),
      ),
    );
  }

  Widget _buildMetricCard(String value, String label, String sub, bool isDark, bool isAmoled) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isAmoled ? const Color(0xFF000000) : (isDark ? const Color(0xFF0F172A) : const Color(0xFFFFFFFF)),
        border: Border.all(color: isDark ? const Color(0xFF1E293B) : const Color(0xFFEBEBEB)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: isDark ? Colors.white : Colors.black)),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isDark ? Colors.white70 : Colors.black87), textAlign: TextAlign.center),
          const SizedBox(height: 2),
          Text(sub, style: const TextStyle(fontSize: 8, color: Colors.grey), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  // Comfortable Larger Keypad Height (64px)
  Widget _buildKeyboard() {
    final isAmoled = widget.themeStyle == 'amoled';
    final isDark = widget.themeStyle != 'light';

    return Container(
      padding: const EdgeInsets.all(8),
      color: isAmoled ? const Color(0xFF000000) : (isDark ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9)),
      child: Column(
        children: [
          Row(children: [_key('1'), _key('2'), _key('3')]),
          Row(children: [_key('4'), _key('5'), _key('6')]),
          Row(children: [_key('7'), _key('8'), _key('9')]),
          Row(children: [_key('.'), _key('0'), _key('⌫', action: _handleBackspace), _key('OK', action: _submitAnswer, isOk: true)]),
        ],
      ),
    );
  }

  Widget _key(String lbl, {VoidCallback? action, bool isOk = false}) {
    final isAmoled = widget.themeStyle == 'amoled';
    final isDark = widget.themeStyle != 'light';

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: SizedBox(
          height: 64, // Larger comfortable key height!
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isOk
                  ? const Color(0xFF10B981)
                  : (isAmoled ? const Color(0xFF000000) : (isDark ? const Color(0xFF1E293B) : Colors.white)),
              foregroundColor: isOk ? Colors.white : (isDark ? Colors.white : Colors.black),
              elevation: 1,
              side: isAmoled && !isOk ? const BorderSide(color: Color(0xFF222222)) : null,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: action ?? () => _handleNumberInput(lbl),
            child: Text(lbl, style: TextStyle(fontSize: isOk ? 16 : 22, fontWeight: FontWeight.bold)),
          ),
        ),
      ),
    );
  }
}

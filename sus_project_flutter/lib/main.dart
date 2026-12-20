import 'dart:async';

import 'package:flutter/material.dart';

import 'client.dart';
import 'theme.dart';
import 'pages/home_page.dart';
import 'pages/map_page.dart';
import 'pages/profile_page.dart';
import 'pages/feedback_page.dart';
import 'pages/simple_pages.dart';
import 'pages/welcome_page.dart';
import 'pages/search_page.dart';
import 'services/sustainability_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Serverpod connection
  await initializeClient();

  // Start the GreenNeighbour application
  runApp(const GreenNeighbourApp());
}

class GreenNeighbourApp extends StatelessWidget {
  const GreenNeighbourApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'GreenNeighbour',
    debugShowCheckedModeBanner: false,
    theme: buildTheme(),
    home: const WelcomeFlow(),
  );
}

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    unawaited(sustainabilityService.startWatching());
  }

  @override
  void dispose() {
    unawaited(sustainabilityService.stopWatching());
    super.dispose();
  }

  void _go(int i) => setState(() => _index = i);

  void _push(Widget w) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => w));

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onNavigate: _go),
      const ReportPage(),
      const MapPage(),
      const DashboardPage(),
      const MyReportsPage(),
      const ChallengesPage(),
    ];

    return Container(
      decoration: const BoxDecoration(
        gradient: AppColors.bgGradient,
      ),
      child: Scaffold(
        appBar: _appBar(),
        drawer: _drawer(),
        body: IndexedStack(index: _index, children: pages),
        bottomNavigationBar: _bottomNav(),
      ),
    );
  }

  PreferredSizeWidget _appBar() => AppBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    toolbarHeight: 68,
    iconTheme: const IconThemeData(color: Colors.white),
    titleSpacing: 0,
    title: Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.eco, color: AppColors.green),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'Green',
                    style: TextStyle(
                      color: AppColors.lime,
                      fontSize: 20,
                    ),
                  ),
                  TextSpan(
                    text: 'Neighbour',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            Text(
              'Clean Neighbourhoods • Sustainable Cities',
              style: TextStyle(
                color: Colors.white,
                fontSize: 9,
              ),
            ),
          ],
        ),
      ],
    ),
    actions: [
      IconButton(
        icon: const Icon(Icons.search),
        onPressed: () => _push(SearchPage(onNavigate: _go)),
      ),
      Stack(
        alignment: Alignment.topRight,
        children: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('1 new update on your report'),
              ),
            ),
          ),
          Positioned(
            right: 10,
            top: 10,
            child: Container(
              width: 9,
              height: 9,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
      GestureDetector(
        onTap: () => _push(const ProfilePage()),
        child: const Padding(
          padding: EdgeInsets.only(right: 12, left: 4),
          child: CircleAvatar(
            radius: 18,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, color: AppColors.dark),
          ),
        ),
      ),
    ],
  );

  Widget _drawer() => Drawer(
    backgroundColor: AppColors.dark,
    child: SafeArea(
      child: ListView(
        children: [
          const ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.eco, color: AppColors.green),
            ),
            title: Text(
              'GreenNeighbour',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              'Hello, Citizen!',
              style: TextStyle(color: Colors.white70),
            ),
          ),
          const Divider(color: Colors.white24),
          _dItem(Icons.person, 'Profile & Settings', const ProfilePage()),
          _dItem(Icons.lightbulb_outline, 'Awareness & Tips', const TipsPage()),
          _dItem(
            Icons.rate_review_outlined,
            'Feedback',
            const FeedbackPage(initialTab: 0),
          ),
          _dItem(
            Icons.report_problem_outlined,
            'File a Complaint',
            const FeedbackPage(initialTab: 1),
          ),
        ],
      ),
    ),
  );

  Widget _dItem(IconData i, String t, Widget page) => ListTile(
    leading: Icon(i, color: AppColors.lime),
    title: Text(t, style: const TextStyle(color: Colors.white)),
    onTap: () {
      Navigator.pop(context);
      _push(page);
    },
  );

  Widget _bottomNav() {
    const items = [
      [Icons.home_rounded, 'Home'],
      [Icons.photo_camera_outlined, 'Report'],
      [Icons.location_on_outlined, 'Map'],
      [Icons.bar_chart_rounded, 'Dashboard'],
      [Icons.assignment_outlined, 'My Reports'],
      [Icons.emoji_events_outlined, 'Challenges'],
    ];

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.dark,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 6),
          child: Row(
            children: List.generate(items.length, (i) {
              final sel = i == _index;

              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _go(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: sel ? AppColors.lime : Colors.transparent,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          items[i][0] as IconData,
                          color: sel ? AppColors.dark : Colors.white,
                          size: 24,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          items[i][1] as String,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: sel ? AppColors.dark : Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

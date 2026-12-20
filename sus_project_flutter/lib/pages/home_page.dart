import 'dart:async';
import 'package:flutter/material.dart';
import '../theme.dart';
import 'feedback_page.dart';
import 'simple_pages.dart';

class _Slide {
  final String title, subtitle, cta;
  final IconData icon;
  final List<Color> colors;
  final int target; // tab index to open
  const _Slide(
    this.title,
    this.subtitle,
    this.cta,
    this.icon,
    this.colors,
    this.target,
  );
}

const _slides = [
  _Slide(
    'Report. Track.\nResolve.',
    'Spot a civic issue?\nReport it, track the action\nand see it resolved.',
    'Report Now',
    Icons.delete_outline,
    [Colors.white, Color(0xFFD9F5C8)],
    1,
  ),
  _Slide(
    'Explore\nHotspots',
    'See garbage hotspots\nnear you on a live\nGPS map.',
    'Open Map',
    Icons.map_outlined,
    [Colors.white, Color(0xFFCDEFF7)],
    2,
  ),
  _Slide(
    'Clean\nChallenge',
    'Join local drives and\nmake a positive impact\nin your neighbourhood.',
    'Join Now',
    Icons.emoji_events_outlined,
    [Colors.white, Color(0xFFFFE9A8)],
    5,
  ),
  _Slide(
    'Track Your\nReports',
    'Follow every\nsubmission from\nreported to resolved.',
    'My Reports',
    Icons.assignment_turned_in_outlined,
    [Colors.white, Color(0xFFE3DAF7)],
    4,
  ),
];

const _quotes = [
  'A Cleaner Neighbourhood\nBuilds a Healthier Tomorrow.',
  'Small Actions,\nBig Change for Our City.',
  'Segregate Today,\nSustain Tomorrow.',
  'Your Report Can Make\nA Street Shine Again.',
];

class HomePage extends StatefulWidget {
  final void Function(int) onNavigate;
  const HomePage({super.key, required this.onNavigate});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _banner = PageController();
  final _quote = PageController();
  int _b = 0, _q = 0;
  Timer? _bt, _qt;

  @override
  void initState() {
    super.initState();
    _bt = Timer.periodic(
      const Duration(seconds: 4),
      (_) => _next(_banner, _b, _slides.length),
    );
    _qt = Timer.periodic(
      const Duration(seconds: 5),
      (_) => _next(_quote, _q, _quotes.length),
    );
  }

  void _next(PageController c, int cur, int n) {
    if (!c.hasClients) return;
    c.animateToPage(
      (cur + 1) % n,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _bt?.cancel();
    _qt?.cancel();
    _banner.dispose();
    _quote.dispose();
    super.dispose();
  }

  void _push(Widget w) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => w));

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 20),
      children: [
        _bannerSection(),
        const SizedBox(height: 14),
        _stats(),
        const SizedBox(height: 14),
        _quickActions(),
        const SizedBox(height: 14),
        _communityImpact(),
        const SizedBox(height: 12),
        _month(),
        const SizedBox(height: 14),
        _quoteSection(),
        const SizedBox(height: 14),
        _feedbackSection(),
      ],
    );
  }

  // ---------- Auto-sliding banner ----------
  Widget _bannerSection() => SizedBox(
    height: 200,
    child: Stack(
      children: [
        PageView.builder(
          controller: _banner,
          itemCount: _slides.length,
          onPageChanged: (i) => setState(() => _b = i),
          itemBuilder: (_, i) {
            final s = _slides[i];
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              padding: const EdgeInsets.fromLTRB(18, 14, 10, 30),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(26),
                border: Border.all(color: Colors.white, width: 2),
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: s.colors,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 6,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.title,
                          style: const TextStyle(
                            color: AppColors.ink,
                            fontSize: 25,
                            height: 1.05,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          s.subtitle,
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 12,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton.icon(
                          onPressed: () => widget.onNavigate(s.target),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.mid,
                            foregroundColor: Colors.white,
                            shape: const StadiumBorder(),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                          ),
                          label: Text(s.cta),
                          icon: const Icon(Icons.arrow_forward, size: 16),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Center(
                      child: Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          color: AppColors.green.withOpacity(.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(s.icon, size: 62, color: AppColors.mid),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        Positioned(
          bottom: 8,
          left: 0,
          right: 0,
          child: _dots(_slides.length, _b, Colors.white70, AppColors.mid),
        ),
      ],
    ),
  );

  Widget _dots(int n, int cur, Color off, Color on) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: List.generate(
      n,
      (i) => AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.symmetric(horizontal: 3),
        width: i == cur ? 18 : 8,
        height: 8,
        decoration: BoxDecoration(
          color: i == cur ? on : off,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
  );

  // ---------- Stats ----------
  Widget _stats() {
    Widget item(IconData i, String v, String l) => Expanded(
      child: Column(
        children: [
          Icon(i, color: AppColors.lime, size: 26),
          const SizedBox(height: 4),
          FittedBox(
            child: Text(
              v,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Text(
            l,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 10),
          ),
        ],
      ),
    );
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.dark,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.green, width: 1.5),
      ),
      child: Row(
        children: [
          item(Icons.groups, '12.4K+', 'Citizens'),
          item(Icons.description, '8,921', 'Total Reports'),
          item(Icons.check_circle, '7,346', 'Resolved (82.3%)'),
          item(Icons.access_time, '1,575', 'In Progress'),
        ],
      ),
    );
  }

  // ---------- Quick actions ----------
  Widget _quickActions() {
    final tiles = [
      _Tile(
        'Report an Issue',
        'Camera • Voice • Text',
        Icons.photo_camera,
        AppColors.green,
        const Color(0xFFE6F2D9),
        () => widget.onNavigate(1),
      ),
      _Tile(
        'Map',
        'View & Explore Hotspots',
        Icons.map,
        const Color(0xFF1E88E5),
        const Color(0xFFDDF1F8),
        () => widget.onNavigate(2),
      ),
      _Tile(
        'Dashboard',
        'Reports • Trends • Impact',
        Icons.bar_chart,
        const Color(0xFFF5A623),
        const Color(0xFFFDE8DF),
        () => widget.onNavigate(3),
      ),
      _Tile(
        'My Reports',
        'Track Your Submissions',
        Icons.assignment,
        const Color(0xFF0E7C5A),
        const Color(0xFFDDEFF1),
        () => widget.onNavigate(4),
      ),
      _Tile(
        'Awareness & Tips',
        'Learn • Follow • Act',
        Icons.lightbulb,
        const Color(0xFFFFC107),
        const Color(0xFFEFF5D8),
        () => _push(const TipsPage()),
      ),
      _Tile(
        'Clean Challenge',
        'Participate • Earn Rewards',
        Icons.emoji_events,
        const Color(0xFFE0A800),
        const Color(0xFFE9E3F7),
        () => widget.onNavigate(5),
      ),
    ];
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
      ),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 2.1,
        children: tiles.map(_tile).toList(),
      ),
    );
  }

  Widget _tile(_Tile t) => InkWell(
    borderRadius: BorderRadius.circular(18),
    onTap: t.onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: t.tint,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: t.color.withOpacity(.18),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(t.icon, color: t.color, size: 24),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  t.sub,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 10, color: Colors.black54),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, size: 18, color: AppColors.ink),
        ],
      ),
    ),
  );

  // ---------- Community impact & month ----------
  Widget _card({required Widget child}) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
    ),
    child: child,
  );

  Widget _communityImpact() => _card(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.eco_rounded, color: AppColors.green),
            SizedBox(width: 8),
            Text(
              'Our Community Impact',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 16,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Together, every report and clean-up action makes a difference.',
          style: TextStyle(color: Colors.black54, fontSize: 12),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            _impactMetric('286', 'Reports', AppColors.ink),
            _impactMetric('245', 'Resolved', AppColors.green),
            _impactMetric('85.6%', 'Resolution', AppColors.ink),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Illustrative prototype figures — replace with live backend data.',
          style: TextStyle(
            color: Colors.black45,
            fontSize: 10,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    ),
  );

  Widget _impactMetric(String value, String label, Color color) => Expanded(
    child: Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: color,
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11, color: Colors.black87),
        ),
      ],
    ),
  );

  Widget _month() {
    Widget n(String v, String l, Color c) => Expanded(
      child: Column(
        children: [
          Text(
            v,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: c,
            ),
          ),
          Text(l, style: const TextStyle(fontSize: 12, color: Colors.black87)),
        ],
      ),
    );
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.calendar_month, color: AppColors.green),
              SizedBox(width: 8),
              Text(
                'This Month in Our Area',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF4F8F2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                n('286', 'Reports', AppColors.ink),
                n('245', 'Resolved', AppColors.green),
                n('85.6%', 'Resolution Rate', AppColors.ink),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------- Quote carousel ----------
  Widget _quoteSection() => Container(
    height: 104,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(22),
      gradient: const LinearGradient(
        colors: [Color(0xFFEAF6DF), Color(0xFFC9EBB5)],
      ),
    ),
    child: Stack(
      alignment: Alignment.center,
      children: [
        PageView.builder(
          controller: _quote,
          itemCount: _quotes.length,
          onPageChanged: (i) => setState(() => _q = i),
          itemBuilder: (_, i) => Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 56),
              child: Text(
                '“${_quotes[i]}”',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontStyle: FontStyle.italic,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 8,
          child: _arrow(Icons.chevron_left, () {
            _quote.previousPage(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
            );
          }),
        ),
        Positioned(
          right: 8,
          child: _arrow(Icons.chevron_right, () {
            _quote.nextPage(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
            );
          }),
        ),
        Positioned(
          bottom: 8,
          left: 0,
          right: 0,
          child: _dots(_quotes.length, _q, Colors.black26, AppColors.green),
        ),
      ],
    ),
  );

  Widget _arrow(IconData i, VoidCallback f) => Material(
    color: Colors.white,
    shape: const CircleBorder(),
    elevation: 2,
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: f,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Icon(i, color: AppColors.ink),
      ),
    ),
  );

  // ---------- Feedback & complaint ----------
  Widget _feedbackSection() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppColors.dark,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: AppColors.green, width: 1.5),
    ),
    child: Column(
      children: [
        Row(
          children: const [
            Icon(Icons.support_agent, color: AppColors.lime),
            SizedBox(width: 8),
            Text(
              'Feedback & Complaints',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Tell us how we can improve, or raise a concern about service quality.',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _push(const FeedbackPage(initialTab: 0)),
                icon: const Icon(Icons.rate_review_outlined, size: 18),
                label: const Text('Feedback'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.lime,
                  foregroundColor: AppColors.dark,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _push(const FeedbackPage(initialTab: 1)),
                icon: const Icon(Icons.report_problem_outlined, size: 18),
                label: const Text('Complaint'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: const BorderSide(color: Colors.white54),
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

class _Tile {
  final String title, sub;
  final IconData icon;
  final Color color, tint;
  final VoidCallback onTap;
  _Tile(this.title, this.sub, this.icon, this.color, this.tint, this.onTap);
}

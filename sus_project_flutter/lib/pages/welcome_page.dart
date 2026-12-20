import 'package:flutter/material.dart';
import '../theme.dart';
import '../main.dart';
import '../screens/sign_in_screen.dart';

class WelcomeFlow extends StatefulWidget {
  const WelcomeFlow({super.key});
  @override
  State<WelcomeFlow> createState() => _WelcomeFlowState();
}

class _WelcomeFlowState extends State<WelcomeFlow>
    with TickerProviderStateMixin {
  late final AnimationController _motion = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 8),
  )..repeat();
  int _page = -1; // cinematic intro first, then onboarding
  final _pages = const [
    _IntroData(
      'A Greener Tomorrow',
      'Small local actions can create a cleaner, healthier neighbourhood.',
      Icons.eco_rounded,
    ),
    _IntroData(
      'Your Community, Your Responsibility',
      'Work together with neighbours to keep public spaces clean and safe.',
      Icons.groups_rounded,
    ),
    _IntroData(
      'Report. Track. Resolve.',
      'Share civic issues, follow their progress and stay informed.',
      Icons.fact_check_rounded,
    ),
    _IntroData(
      'Be the Change',
      'Take part in challenges and build sustainable habits every day.',
      Icons.energy_savings_leaf_rounded,
    ),
  ];

  @override
  void dispose() {
    _motion.dispose();
    super.dispose();
  }

  void _finish() =>
      Navigator.of(
        context,
      ).pushReplacement(
        MaterialPageRoute(
          builder: (_) => const SignInScreen(child: Shell()),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _motion,
        builder: (context, _) => Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF092F26), Color(0xFF176B46), Color(0xFFB5DDA0)],
            ),
          ),
          child: SafeArea(child: _page == -1 ? _cinematic() : _onboarding()),
        ),
      ),
    );
  }

  Widget _cinematic() {
    final t = _motion.value;
    return Stack(
      children: [
        Positioned(
          top: 55 + 12 * (1 - t),
          right: 35,
          child: const Icon(
            Icons.wb_sunny_rounded,
            color: Color(0xFFFFE69A),
            size: 58,
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 150,
          child: Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, .001)
              ..rotateX(-.28)
              ..rotateZ((t - .5) * .025),
            child: _cityScene(),
          ),
        ),
        Positioned(
          left: 24,
          right: 24,
          bottom: 55,
          child: Column(
            children: [
              const Icon(Icons.eco_rounded, color: Color(0xFFD5FF8A), size: 54),
              const SizedBox(height: 8),
              const Text(
                'GreenNeighbour',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  letterSpacing: .3,
                ),
              ),
              const SizedBox(height: 7),
              const Text(
                'Clean Neighbourhoods • Sustainable Cities',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: 190,
                child: FilledButton(
                  onPressed: () => setState(() => _page = 0),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFD5FF8A),
                    foregroundColor: AppColors.dark,
                  ),
                  child: const Text('Explore GreenNeighbour'),
                ),
              ),
              TextButton(
                onPressed: () => setState(() => _page = 0),
                child: const Text(
                  'Skip intro',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _cityScene() => SizedBox(
    height: 300,
    child: Stack(
      alignment: Alignment.bottomCenter,
      children: [
        Container(
          height: 155,
          decoration: BoxDecoration(
            color: const Color(0xFF6DAE69),
            borderRadius: BorderRadius.circular(28),
          ),
        ),
        Positioned(
          bottom: 30,
          left: 24,
          child: _building(76, 140, const Color(0xFFE7F1D5)),
        ),
        Positioned(
          bottom: 30,
          left: 110,
          child: _building(90, 190, const Color(0xFFBBDCA9)),
        ),
        Positioned(
          bottom: 30,
          right: 105,
          child: _building(82, 160, const Color(0xFFE9E5C8)),
        ),
        Positioned(
          bottom: 30,
          right: 20,
          child: _building(74, 125, const Color(0xFFD5E8C3)),
        ),
        Positioned(
          bottom: 8,
          left: 0,
          right: 0,
          child: Container(
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFF526F50),
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        Positioned(bottom: 32, left: 12, child: _tree()),
        Positioned(bottom: 32, right: 12, child: _tree()),
      ],
    ),
  );

  Widget _building(double w, double h, Color color) => Container(
    width: w,
    height: h,
    decoration: BoxDecoration(
      color: color,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(9)),
      boxShadow: const [
        BoxShadow(
          color: Colors.black26,
          blurRadius: 12,
          offset: Offset(4, 7),
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.all(10),
      child: GridView.count(
        crossAxisCount: 2,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 9,
        crossAxisSpacing: 9,
        children: List.generate(
          8,
          (_) => Container(
            decoration: BoxDecoration(
              color: const Color(0xFF6D9C7A),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),
      ),
    ),
  );
  Widget _tree() =>
      const Icon(Icons.park_rounded, color: Color(0xFF174E35), size: 54);

  Widget _onboarding() {
    final d = _pages[_page];
    return Padding(
      padding: const EdgeInsets.fromLTRB(25, 18, 25, 25),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.eco, color: Color(0xFFD5FF8A)),
              const SizedBox(width: 7),
              const Text(
                'GreenNeighbour',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: _finish,
                child: const Text(
                  'Skip',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            width: 230,
            height: 230,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .13),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white24, width: 2),
            ),
            child: Center(
              child: Container(
                width: 165,
                height: 165,
                decoration: const BoxDecoration(
                  color: Color(0xFFD5FF8A),
                  shape: BoxShape.circle,
                ),
                child: Icon(d.icon, size: 88, color: AppColors.dark),
              ),
            ),
          ),
          const SizedBox(height: 42),
          Text(
            d.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.w900,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 15),
          Text(
            d.subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withValues(alpha: .85),
              fontSize: 15,
              height: 1.5,
            ),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _pages.length,
              (i) => AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: i == _page ? 25 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == _page ? const Color(0xFFD5FF8A) : Colors.white38,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              if (_page > 0)
                TextButton(
                  onPressed: () => setState(() => _page--),
                  child: const Text(
                    'Back',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              const Spacer(),
              FilledButton(
                onPressed: () => _page == _pages.length - 1
                    ? _finish()
                    : setState(() => _page++),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFD5FF8A),
                  foregroundColor: AppColors.dark,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 14,
                  ),
                ),
                child: Text(
                  _page == _pages.length - 1 ? 'Get Started' : 'Next',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IntroData {
  final String title, subtitle;
  final IconData icon;
  const _IntroData(this.title, this.subtitle, this.icon);
}

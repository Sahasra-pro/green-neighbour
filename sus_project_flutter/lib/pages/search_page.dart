import 'package:flutter/material.dart';
import '../theme.dart';
import 'profile_page.dart';

class SearchPage extends StatefulWidget {
  final ValueChanged<int> onNavigate;
  const SearchPage({super.key, required this.onNavigate});
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchItem {
  final String title, detail, category, keywords;
  final IconData icon;
  final int tab;
  const _SearchItem(
    this.title,
    this.detail,
    this.category,
    this.keywords,
    this.icon,
    this.tab,
  );
}

class _SearchPageState extends State<SearchPage> {
  final _controller = TextEditingController();
  String _query = '';
  String _filter = 'All';
  static const _items = <_SearchItem>[
    _SearchItem(
      'Report a civic issue',
      'Submit garbage, drainage, dumping or streetlight complaints.',
      'Actions',
      'report complaint submit garbage drain dumping streetlight camera voice',
      Icons.add_a_photo,
      1,
    ),
    _SearchItem(
      'Community map',
      'Explore neighbourhood hotspots and reported issues.',
      'Explore',
      'map location hotspot nearby places',
      Icons.map_outlined,
      2,
    ),
    _SearchItem(
      'Impact dashboard',
      'View community reports, resolution trends and progress.',
      'Explore',
      'dashboard analytics statistics impact reports resolved',
      Icons.analytics_outlined,
      3,
    ),
    _SearchItem(
      'My reports',
      'Track the status of issues you have submitted.',
      'Actions',
      'my reports pending progress resolved status track',
      Icons.assignment_outlined,
      4,
    ),
    _SearchItem(
      'Green challenges',
      'Join clean-up drives and sustainability activities.',
      'Community',
      'challenge clean drive plastic free segregation rewards',
      Icons.emoji_events_outlined,
      5,
    ),
    _SearchItem(
      'Waste segregation',
      'Separate wet, dry and hazardous waste correctly.',
      'Learn',
      'waste segregation wet dry hazardous recycling',
      Icons.recycling,
      -1,
    ),
    _SearchItem(
      'Reduce single-use plastic',
      'Choose reusable bags, bottles and containers.',
      'Learn',
      'plastic reusable reduce sustainability',
      Icons.water_drop_outlined,
      -1,
    ),
    _SearchItem(
      'Save water',
      'Fix leaks and use water responsibly at home.',
      'Learn',
      'water conservation save leak',
      Icons.water_outlined,
      -1,
    ),
    _SearchItem(
      'Community clean-up',
      'Organise or participate in a local clean-up.',
      'Community',
      'volunteer clean neighbourhood community drive',
      Icons.groups_outlined,
      5,
    ),
    _SearchItem(
      'Profile & preferences',
      'Manage your citizen details and app preferences.',
      'Actions',
      'profile account settings personal language notifications',
      Icons.person_outline,
      -2,
    ),
  ];
  List<_SearchItem> get _results {
    final q = _query.trim().toLowerCase();
    return _items.where((e) {
      final matchesText =
          q.isEmpty ||
          '${e.title} ${e.detail} ${e.category} ${e.keywords}'
              .toLowerCase()
              .contains(q);
      return matchesText && (_filter == 'All' || e.category == _filter);
    }).toList();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _open(_SearchItem item) {
    if (item.tab >= 0) {
      Navigator.pop(context);
      widget.onNavigate(item.tab);
    } else if (item.tab == -2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ProfilePage()),
      );
    } else {
      showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(item.title),
          content: Text(
            '${item.detail}\n\nTip: Make this a regular habit and encourage neighbours to take part.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Got it'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search GreenNeighbour'),
        backgroundColor: AppColors.dark,
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.bgGradient),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
              child: TextField(
                controller: _controller,
                autofocus: true,
                onChanged: (v) => setState(() => _query = v),
                decoration: InputDecoration(
                  hintText: 'Search reports, waste, map, challenges…',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            _controller.clear();
                            setState(() => _query = '');
                          },
                        ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: ['All', 'Actions', 'Explore', 'Community', 'Learn']
                    .map(
                      (filter) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ChoiceChip(
                          label: Text(filter),
                          selected: _filter == filter,
                          onSelected: (_) => setState(() => _filter = filter),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            Expanded(
              child: results.isEmpty
                  ? const Center(
                      child: Text(
                        'No matches found. Try “waste”, “report” or “map”.',
                        style: TextStyle(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.all(14),
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            _query.isEmpty
                                ? 'POPULAR IN GREENNEIGHBOUR'
                                : '${results.length} RESULTS',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        for (final item in results)
                          Card(
                            color: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: const Color(0xFFE6F2D9),
                                child: Icon(item.icon, color: AppColors.green),
                              ),
                              title: Text(
                                item.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.ink,
                                ),
                              ),
                              subtitle: Text(
                                item.detail,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              trailing: const Icon(Icons.chevron_right),
                              onTap: () => _open(item),
                            ),
                          ),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

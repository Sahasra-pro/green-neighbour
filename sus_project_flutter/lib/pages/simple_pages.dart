import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sus_project_client/sus_project_client.dart';

import '../services/sustainability_service.dart';
import '../theme.dart';

Widget _white({required Widget child, EdgeInsets? margin}) => Container(
  margin: margin ?? const EdgeInsets.only(bottom: 12),
  padding: const EdgeInsets.all(14),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
  ),
  child: child,
);

const _h = TextStyle(
  fontWeight: FontWeight.w800,
  fontSize: 16,
  color: AppColors.ink,
);

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});
  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  String _cat = 'Garbage overflow';
  final _desc = TextEditingController();
  final _descriptionFocus = FocusNode();
  final _picker = ImagePicker();
  XFile? _photo;
  Uint8List? _photoBytes;
  bool _submitting = false;

  @override
  void dispose() {
    _desc.dispose();
    _descriptionFocus.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto(ImageSource source) async {
    try {
      final file = await _picker.pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1600,
        maxHeight: 1600,
      );
      if (file == null) return;
      final length = await file.length();
      if (length > 5 * 1024 * 1024) {
        throw ArgumentError('Choose an image smaller than 5 MB.');
      }
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      setState(() {
        _photo = file;
        _photoBytes = bytes;
      });
    } catch (error) {
      if (mounted) _showMessage('Could not select the photo: $error');
    }
  }

  Future<void> _submit() async {
    if (_desc.text.trim().isEmpty) {
      _showMessage('Describe the activity before submitting.');
      return;
    }
    setState(() => _submitting = true);
    try {
      await sustainabilityService.submitActivity(
        title: 'Community report: $_cat',
        category: _cat,
        description: _desc.text.trim(),
        photo: _photo,
      );
      if (!mounted) return;
      _desc.clear();
      setState(() {
        _photo = null;
        _photoBytes = null;
      });
      _showMessage('Report saved. You earned 10 green points.');
    } catch (error) {
      if (mounted) _showMessage('Report could not be saved: $error');
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget method(IconData icon, String title, VoidCallback onTap) => Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: const Color(0xFFE6F2D9),
              child: Icon(icon, color: AppColors.green, size: 28),
            ),
            const SizedBox(height: 6),
            Text(title, style: const TextStyle(color: AppColors.ink)),
          ],
        ),
      ),
    );
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        _white(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Report an Issue', style: _h),
              const SizedBox(height: 12),
              Row(
                children: [
                  method(
                    Icons.photo_camera,
                    'Camera',
                    () => _pickPhoto(ImageSource.camera),
                  ),
                  method(
                    Icons.photo_library_outlined,
                    'Gallery',
                    () => _pickPhoto(ImageSource.gallery),
                  ),
                  method(
                    Icons.edit,
                    'Text',
                    () =>
                        FocusScope.of(context).requestFocus(_descriptionFocus),
                  ),
                ],
              ),
            ],
          ),
        ),
        _white(
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: _cat,
                decoration: InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                items:
                    [
                          'Garbage overflow',
                          'Illegal dumping',
                          'Blocked drain',
                          'Broken streetlight',
                          'Other',
                        ]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                onChanged: (v) => setState(() => _cat = v!),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _desc,
                focusNode: _descriptionFocus,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Describe the issue',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              if (_photoBytes != null) ...[
                const SizedBox(height: 12),
                Stack(
                  alignment: Alignment.topRight,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Image.memory(
                        _photoBytes!,
                        height: 180,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    IconButton.filledTonal(
                      onPressed: () => setState(() {
                        _photo = null;
                        _photoBytes = null;
                      }),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitting ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.mid,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: _submitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Submit Report'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    sustainabilityService.addListener(_onChanged);
    unawaited(sustainabilityService.startWatching());
  }

  @override
  void dispose() {
    sustainabilityService.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final dashboard = sustainabilityService.dashboard;
    if (dashboard == null) {
      return Center(
        child: sustainabilityService.error == null
            ? const CircularProgressIndicator()
            : Text(
                'Could not load your dashboard: ${sustainabilityService.error}',
              ),
      );
    }
    final activities = dashboard.activities;
    final profile = dashboard.profile;
    final now = DateTime.now();
    final startOfToday = DateTime(now.year, now.month, now.day);
    final dailyCounts = List<int>.filled(7, 0);
    for (final activity in activities) {
      final localDate = activity.createdAt.toLocal();
      final activityDay = DateTime(
        localDate.year,
        localDate.month,
        localDate.day,
      );
      final daysAgo = startOfToday.difference(activityDay).inDays;
      if (daysAgo >= 0 && daysAgo < 7) dailyCounts[6 - daysAgo]++;
    }
    const weekdayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final days = List.generate(7, (i) {
      final date = startOfToday.subtract(Duration(days: 6 - i));
      return weekdayNames[date.weekday - 1];
    });
    final nextMilestone = profile.activityCount < 3
        ? 3
        : profile.activityCount < 10
        ? 10
        : null;
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        if (sustainabilityService.error != null)
          _white(
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Live updates stopped: ${sustainabilityService.error}',
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
                TextButton(
                  onPressed: () => sustainabilityService.retryWatching(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        _white(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Welcome, ${profile.fullName}', style: _h),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _DashboardStat(
                    value: '${profile.points}',
                    label: 'Green points',
                  ),
                  _DashboardStat(
                    value: '${profile.activityCount}',
                    label: 'Activities',
                  ),
                  _DashboardStat(
                    value: '${dashboard.rewards.length}',
                    label: 'Rewards',
                  ),
                ],
              ),
            ],
          ),
        ),
        _white(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Your activity this week', style: _h),
              const SizedBox(height: 14),
              SizedBox(
                height: 150,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: List.generate(
                    7,
                    (i) => Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 24,
                          height: (12 + dailyCounts[i] * 18)
                              .clamp(12, 108)
                              .toDouble(),
                          decoration: BoxDecoration(
                            color: AppColors.green,
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(days[i], style: const TextStyle(fontSize: 11)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        _white(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Next reward', style: _h),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: nextMilestone == null
                    ? 1
                    : (profile.activityCount / nextMilestone).clamp(0.0, 1.0),
                minHeight: 12,
                color: AppColors.green,
                borderRadius: BorderRadius.circular(8),
              ),
              const SizedBox(height: 6),
              Text(
                nextMilestone == null
                    ? 'You have earned every available milestone reward.'
                    : '${profile.activityCount} of $nextMilestone activities completed',
              ),
            ],
          ),
        ),
        if (dashboard.rewards.isNotEmpty)
          _white(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Rewards earned', style: _h),
                const SizedBox(height: 8),
                for (final reward in dashboard.rewards)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.emoji_events_outlined,
                      color: Color(0xFFE0A800),
                    ),
                    title: Text(reward.title),
                    subtitle: Text(
                      '${reward.description} • ${reward.pointsRequired} points',
                    ),
                  ),
              ],
            ),
          ),
        if (activities.isNotEmpty)
          _white(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Recent activities', style: _h),
                const SizedBox(height: 8),
                for (final activity in activities.take(5))
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFE6F2D9),
                      child: Icon(Icons.eco_outlined, color: AppColors.green),
                    ),
                    title: Text(activity.title),
                    subtitle: Text(
                      '${activity.category} • ${activity.pointsAwarded} points',
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

class _DashboardStat extends StatelessWidget {
  final String value;
  final String label;

  const _DashboardStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        value,
        style: const TextStyle(
          color: AppColors.green,
          fontSize: 22,
          fontWeight: FontWeight.w900,
        ),
      ),
      Text(label, style: const TextStyle(fontSize: 12)),
    ],
  );
}

class MyReportsPage extends StatefulWidget {
  const MyReportsPage({super.key});

  @override
  State<MyReportsPage> createState() => _MyReportsPageState();
}

class _MyReportsPageState extends State<MyReportsPage> {
  @override
  void initState() {
    super.initState();
    sustainabilityService.addListener(_onChanged);
    unawaited(sustainabilityService.startWatching());
  }

  @override
  void dispose() {
    sustainabilityService.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final dashboard = sustainabilityService.dashboard;
    if (dashboard == null) {
      return Center(
        child: sustainabilityService.error == null
            ? const CircularProgressIndicator()
            : Text(
                'Could not load your reports: ${sustainabilityService.error}',
              ),
      );
    }
    if (dashboard.activities.isEmpty) {
      return const Center(
        child: Text('No reports yet. Submit one to get started.'),
      );
    }
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        if (sustainabilityService.error != null)
          _white(
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Live updates stopped: ${sustainabilityService.error}',
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
                TextButton(
                  onPressed: () => sustainabilityService.retryWatching(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        for (final activity in dashboard.activities)
          _white(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: Color(0xFFE6F2D9),
                      child: Icon(Icons.delete_outline, color: AppColors.green),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        activity.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    Chip(
                      label: const Text(
                        'Submitted',
                        style: TextStyle(fontSize: 11, color: Colors.white),
                      ),
                      backgroundColor: AppColors.green,
                      visualDensity: VisualDensity.compact,
                    ),
                  ],
                ),
                if (activity.description?.isNotEmpty == true) ...[
                  const SizedBox(height: 8),
                  Text(activity.description!),
                ],
                if (activity.photoUrl != null) ...[
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      activity.photoUrl.toString(),
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image_outlined),
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Text(
                  '${activity.category} • ${activity.pointsAwarded} points • '
                  '${activity.createdAt.toLocal()}',
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class ChallengesPage extends StatelessWidget {
  const ChallengesPage({super.key});
  @override
  Widget build(BuildContext context) {
    const items = [
      ['Plastic-Free Week', 'Report 5 plastic dumping spots', .6],
      ['Clean Street Drive', 'Join a weekend clean-up', .3],
      ['Segregation Star', 'Share 3 awareness tips', .9],
    ];
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        for (final c in items)
          _white(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.emoji_events, color: Color(0xFFE0A800)),
                    const SizedBox(width: 8),
                    Text(c[0] as String, style: _h),
                  ],
                ),
                const SizedBox(height: 4),
                Text(c[1] as String),
                const SizedBox(height: 10),
                LinearProgressIndicator(
                  value: c[2] as double,
                  minHeight: 10,
                  color: AppColors.green,
                  borderRadius: BorderRadius.circular(8),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text('Join'),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class TipsPage extends StatelessWidget {
  const TipsPage({super.key});
  @override
  Widget build(BuildContext context) {
    const tips = [
      ['Segregate wet and dry waste', Icons.recycling],
      ['Carry a cloth bag, avoid plastic', Icons.shopping_bag_outlined],
      ['Never dump waste near drains', Icons.water_drop_outlined],
      ['Compost kitchen waste at home', Icons.eco_outlined],
    ];
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.bgGradient),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          title: const Text('Awareness & Tips'),
        ),
        body: ListView(
          padding: const EdgeInsets.all(14),
          children: [
            for (final t in tips)
              _white(
                child: Row(
                  children: [
                    Icon(t[1] as IconData, color: AppColors.green, size: 30),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        t[0] as String,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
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

import 'package:flutter/material.dart';
import '../theme.dart';

class FeedbackPage extends StatelessWidget {
  final int initialTab;
  const FeedbackPage({super.key, this.initialTab = 0});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppColors.bgGradient),
      child: DefaultTabController(
        length: 2,
        initialIndex: initialTab,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            foregroundColor: Colors.white,
            title: const Text('Feedback & Complaints'),
            bottom: const TabBar(
              indicatorColor: AppColors.lime,
              labelColor: AppColors.lime,
              unselectedLabelColor: Colors.white70,
              tabs: [Tab(text: 'Feedback'), Tab(text: 'Complaint')],
            ),
          ),
          body: const TabBarView(children: [_FeedbackForm(), _ComplaintForm()]),
        ),
      ),
    );
  }
}

Widget _wrap(List<Widget> kids) => ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(22)),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: kids.expand((w) => [w, const SizedBox(height: 12)]).toList()),
        ),
      ],
    );

InputDecoration _dec(String l) => InputDecoration(
    labelText: l,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)));

class _FeedbackForm extends StatefulWidget {
  const _FeedbackForm();
  @override
  State<_FeedbackForm> createState() => _FeedbackFormState();
}

class _FeedbackFormState extends State<_FeedbackForm> {
  int _stars = 4;
  String _cat = 'App experience';
  final _msg = TextEditingController();

  @override
  Widget build(BuildContext context) => _wrap([
        const Text('How was your experience?',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppColors.ink)),
        Row(
            children: List.generate(
                5,
                (i) => IconButton(
                      onPressed: () => setState(() => _stars = i + 1),
                      icon: Icon(i < _stars ? Icons.star : Icons.star_border,
                          color: const Color(0xFFE0A800), size: 34),
                    ))),
        DropdownButtonFormField<String>(
          value: _cat,
          decoration: _dec('Category'),
          items: ['App experience', 'Map & GPS', 'Response time', 'Suggestion', 'Other']
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (v) => setState(() => _cat = v!),
        ),
        TextField(controller: _msg, maxLines: 5, decoration: _dec('Your feedback')),
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Thank you for your feedback!')));
            _msg.clear();
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.mid, foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14)),
          child: const Text('Submit Feedback'),
        ),
      ]);
}

class _ComplaintForm extends StatefulWidget {
  const _ComplaintForm();
  @override
  State<_ComplaintForm> createState() => _ComplaintFormState();
}

class _ComplaintFormState extends State<_ComplaintForm> {
  String _type = 'Delayed resolution';
  String _priority = 'Medium';
  final _loc = TextEditingController();
  final _msg = TextEditingController();

  @override
  Widget build(BuildContext context) => _wrap([
        const Text('Raise a complaint',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: AppColors.ink)),
        DropdownButtonFormField<String>(
          value: _type,
          decoration: _dec('Complaint type'),
          items: ['Delayed resolution', 'Wrong status update', 'Staff behaviour', 'Fake / duplicate report', 'Other']
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (v) => setState(() => _type = v!),
        ),
        TextField(
            controller: _loc,
            decoration: _dec('Report ID or location').copyWith(
                prefixIcon: const Icon(Icons.location_on_outlined))),
        Wrap(
          spacing: 8,
          children: ['Low', 'Medium', 'High']
              .map((p) => ChoiceChip(
                    label: Text(p),
                    selected: _priority == p,
                    selectedColor: AppColors.lime,
                    onSelected: (_) => setState(() => _priority = p),
                  ))
              .toList(),
        ),
        TextField(controller: _msg, maxLines: 5, decoration: _dec('Describe the problem')),
        OutlinedButton.icon(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Photo attach (demo)'))),
          icon: const Icon(Icons.attach_file),
          label: const Text('Attach photo'),
        ),
        ElevatedButton(
          onPressed: () {
            final id = 'CMP-${DateTime.now().millisecondsSinceEpoch % 100000}';
            ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Complaint submitted. Ticket $id')));
            _msg.clear();
            _loc.clear();
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700, foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14)),
          child: const Text('Submit Complaint'),
        ),
      ]);
}

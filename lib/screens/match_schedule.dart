import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_match_of_day/widgets/app_bottom_nav_bar.dart';

class MatchSchedulePage extends StatelessWidget {
  const MatchSchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Match Schedule'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.today), text: 'Today'),
              Tab(icon: const Icon(Icons.calendar_today), text: 'Tomorrow'),
              Tab(icon: Icon(Icons.calendar_month), text: 'All'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildMatchList(filter: 'today'),
            _buildMatchList(filter: 'tomorrow'),
            _buildMatchList(),
          ],
        ),
        bottomNavigationBar: const AppBottomNavBar(currentIndex: 1),
      ),
    );
  }

  Widget _buildMatchList({String? filter}) {
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance.collection('matches').snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final matches = snapshot.data!.docs;
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final tomorrow = today.add(const Duration(days: 1));

       final filteredMatches = matches.where((doc) {
  final match = doc.data() as Map<String, dynamic>;
  final matchDate = (match['date'] as Timestamp).toDate();

  final matchDay = DateTime(matchDate.year, matchDate.month, matchDate.day);

  if (filter == 'today') {
    return matchDay == today;
  } else if (filter == 'tomorrow') {
    return matchDay == tomorrow;
  }
  return true;
}).toList();

        if (filteredMatches.isEmpty) {
          return const Center(child: Text('No matches scheduled'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: filteredMatches.length,
          itemBuilder: (context, index) {
            final match = filteredMatches[index].data() as Map<String, dynamic>;
            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const Icon(Icons.sports_soccer, color: Colors.red),
                title: Text(
                  "${match['teamA']} vs ${match['teamB']}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "${match['league']} • ${match['time']}",
                  style: TextStyle(color: Colors.grey.shade600),
                ),
                trailing: const Icon(Icons.chevron_right),
              ),
            );
          },
        );
      },
    );
  }
}
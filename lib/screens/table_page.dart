import 'package:flutter/material.dart';
import 'package:flutter_match_of_day/widgets/app_bottom_nav_bar.dart';

class TablePage extends StatelessWidget {
  const TablePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('League Table')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('Pos')),
                    DataColumn(label: Text('Team')),
                    DataColumn(label: Text('Pts')),
                    DataColumn(label: Text('GD')),
                  ],
                  rows: [
                    _buildTableRow(1, 'Al Ahly', 33, 25),
                    _buildTableRow(2, 'Zamalek', 30, 18),
                    _buildTableRow(3, 'Pyramids', 28, 15),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 3),
    );
  }

  DataRow _buildTableRow(int pos, String team, int pts, int gd) {
    return DataRow(
      cells: [
        DataCell(Text(pos.toString())),
        DataCell(
          Text(team),
        ),
        DataCell(Text(pts.toString())),
        DataCell(Text('+$gd')),
      ],
    );
  }
}
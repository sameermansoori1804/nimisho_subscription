import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CalendarStrip extends StatefulWidget {
  @override
  _CalendarStripState createState() => _CalendarStripState();
}

class _CalendarStripState extends State<CalendarStrip> {
  final int daysToShow = 7; // show today + next 6 days
  late List<DateTime> dates;

  @override
  void initState() {
    super.initState();
    dates = List.generate(daysToShow, (index) {
      return DateTime.now().add(Duration(days: index));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: dates.length,
        itemBuilder: (context, index) {
          final date = dates[index];
          final dayNumber = DateFormat('d').format(date); // e.g. 4, 5, 6
          final dayName = DateFormat('E').format(date); // e.g. Mon, Tue

          return GestureDetector(
            onTap: () {
              print("Selected index: $index | Date: $date");
            },
            child: Container(
              width: 60,
              margin: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                color: index == 0 ? Colors.green : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(dayNumber, // 0,1,2...
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: index == 0 ? Colors.white : Colors.black)),
                  Text(dayName,
                      style: TextStyle(
                          fontSize: 12,
                          color: index == 0 ? Colors.white70 : Colors.grey)),
                  SizedBox(height: 4),
                  Text("0",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: index == 0 ? Colors.white : Colors.black)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }//check kar
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/checkout/controllers/checkout_controller.dart';

class CalendarStrip extends StatefulWidget {
  @override
  _CalendarStripState createState() => _CalendarStripState();
}

class _CalendarStripState extends State<CalendarStrip> {
  // Short names mapping
  final Map<String, String> shortDays = {
    "sunday": "Sun",
    "monday": "Mon",
    "tuesday": "Tue",
    "wednesday": "Wed",
    "thursday": "Thu",
    "friday": "Fri",
    "saturday": "Sat",
  };

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CheckoutController>(builder: (checkoutController) {
      var weekData = checkoutController.weekData; // Map<String, dynamic>?

      // ✅ If null, return empty box
      if (weekData == null || weekData.isEmpty) {
        return const SizedBox.shrink();
      }

      return Container(
        height: 65,
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: weekData.entries.map((entry) {
            String day = entry.key;
            int value = entry.value ?? 0;
            String shortDay = shortDays[day] ?? day.substring(0, 3);

            return Container(
              width: 40,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("${weekData.keys.toList().indexOf(day) + 1}",
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black)),
                  Text(shortDay,
                      style: const TextStyle(fontSize: 10, color: Colors.black)),
                  const SizedBox(height: 4),
                  Text("$value",
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black)),
                ],
              ),
            );
          }).toList(),
        ),
      );
    });
  }
}

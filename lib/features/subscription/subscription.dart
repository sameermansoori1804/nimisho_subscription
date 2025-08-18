import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../coupon/controllers/coupon_controller.dart';
import '../item/controllers/item_controller.dart';

class ItemCustomSubscription extends StatefulWidget {
  @override
  _ItemCustomSubscriptionState createState() => _ItemCustomSubscriptionState();
}

class _ItemCustomSubscriptionState extends State<ItemCustomSubscription> {



  @override
  Widget build(BuildContext context) {
    return GetBuilder<CouponController>(
      builder: (couponController) {
        return Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSubscriptionTypeSection(couponController),
              SizedBox(height: 24),
              _buildDateSection(),
              SizedBox(height: 24),
              _buildTimeSection(),
              SizedBox(height: 24),
              _buildDaysSection(),
            ],
          ),
        );
      }
    );
  }

  Widget _buildSubscriptionTypeSection(CouponController couponController) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Subscription Type',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        SizedBox(height: 12),
        Row(
          children: [
            _buildSubscriptionButton('Daily'),
            SizedBox(width: 8),
            _buildSubscriptionButton('Weekly'),
            SizedBox(width: 8),
            _buildSubscriptionButton('Alternate'),
          ],
        ),
      ],
    );
  }

  Widget _buildSubscriptionButton(String type) {
    return GetBuilder<ItemController>(
        builder: (itemController) {
          bool isSelected =itemController.selectedSubscription == type;

          return Expanded(
          child: GestureDetector(
            onTap: () {

              itemController.setSubscription(selectedSubType: type);
              print(itemController.selectedSubscription);
              // setState(() {
              //   Get.find<ItemController>().subscriptionType = type;
              // });
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? Colors.green[400] : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected ? Colors.green[400]! : Colors.grey[300]!,
                ),
              ),
              child: Center(
                child: Text(
                  type,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.grey[700],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        );
      }
    );
  }

  Widget _buildDateSection() {
    return GetBuilder<ItemController>(
        builder: (itemController) {
        return Column(
          children: [
            _buildDateField('Start Date', itemController.startDate, (date) {
              itemController.setstartDate(selectStartDate: date);

            }),
            SizedBox(height: 16),
            _buildDateField('End Date', itemController.endDate, (date) {
              itemController.setendDate(selectEndTime: date);
            }),
          ],
        );
      }
    );
  }

  Widget _buildDateField(String label, DateTime? selectedDate, Function(DateTime) onDateSelected) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        SizedBox(height: 8),
        GestureDetector(
          onTap: () async {
            DateTime? picked = await showDatePicker(
              context: context,
              initialDate: selectedDate ?? DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(Duration(days: 365)),
            );
            if (picked != null) {
              onDateSelected(picked);
            }
          },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  selectedDate != null
                      ? '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'
                      : 'Choose ${label.toLowerCase()}',
                  style: TextStyle(
                    color: selectedDate != null ? Colors.black : Colors.grey[500],
                    fontSize: 16,
                  ),
                ),
                Icon(Icons.calendar_today, color: Colors.grey[400], size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeSection() {
    return  GetBuilder<ItemController>(
        builder: (itemController) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Scheduled Time',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
            SizedBox(height: 8),
            GestureDetector(
              onTap: () async {
                TimeOfDay? pickedStart = await showTimePicker(
                  context: context,
                  initialTime: itemController.startTime,
                );
                if (pickedStart != null) {
                  TimeOfDay? pickedEnd = await showTimePicker(
                    context: context,
                    initialTime: itemController.endTime,
                  );
                  if (pickedEnd != null) {

                    itemController.setSheduleTime(selectEndTime: pickedEnd,selectStartTime: pickedStart);

                  }
                }
              },
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${itemController.startTime.format(context)} - ${itemController.endTime.format(context)}',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.green[400],
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.access_time,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }
    );
  }

  Widget _buildDaysSection() {

    return GetBuilder<ItemController>(
      builder: (itemController) {

        if (itemController.selectedSubscription != 'Weekly') {
          return SizedBox.shrink(); // Returns an empty widget
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Days',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(7, (index) {
                String day = itemController.weekDays[index];
                String fullDay = itemController.weekDaysFull[index];
                bool isSelected = itemController.selectedDays.contains(fullDay);


                return GestureDetector(
                  onTap: () {
                    setState(() {
                      itemController.setSelectedDays(index: index);
                    });
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.green[400] : Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.green[400]! : Colors.grey[300]!,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        day,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ],
        );
      }
    );
  }
}

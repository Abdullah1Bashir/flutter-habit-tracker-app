import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/Extension/space_exs.dart';
import '../../../provider/task_provider.dart';
import 'details_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final _ = screenWidth * 0.05;
    final _ = screenHeight * 0.02;
    final _ = screenWidth < 360;
    final tasks = provider.dailyTasks;
    final completed = tasks.where((t) => t.isCompleted).length;
    final selectedDay = provider.selectedDate;
    final dailyTasks = provider.historyTasks.where((task) {
      return isSameDay(task.createdAtDate, selectedDay);
    }).toList();

    final _ = dailyTasks.where((task) => task.isCompleted).length;

    return Scaffold(
      backgroundColor: Color(0xFF113011),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("History", style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TableCalendar(
              focusedDay: provider.focusedDay,
              firstDay: DateTime.utc(2023),
              lastDay: DateTime.utc(2050),
              selectedDayPredicate: (day) =>
                  isSameDay(day, provider.selectedDate),

              headerStyle: HeaderStyle(
                formatButtonVisible: false,
                titleCentered: true,
                titleTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                leftChevronIcon: Icon(Icons.chevron_left, color: Colors.white),
                rightChevronIcon: Icon(
                  Icons.chevron_right,
                  color: Colors.white,
                ),
              ),

              daysOfWeekStyle: DaysOfWeekStyle(
                weekdayStyle: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                weekendStyle: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              calendarBuilders: CalendarBuilders(
                markerBuilder: (context, date, events) {
                  bool isAnyTaskCompleted = provider.historyTasks.any((task) {
                    String key =
                        "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
                    return (task.dailyRecords?[key] ?? 0.0) > 0;
                  });

                  if (isAnyTaskCompleted) {
                    return Positioned(
                      bottom: 1,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF2BEE79),
                        ),
                        width: 6,
                        height: 6,
                      ),
                    );
                  }
                  return SizedBox.shrink();
                },
              ),

              onDaySelected: (selectedDay, focusedDay) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  provider.setDate(selectedDay);
                  provider.setFocusedDay(focusedDay);
                });
              },
              onPageChanged: (focusedDay) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  provider.setFocusedDay(focusedDay);
                });
              },
              calendarStyle: CalendarStyle(
                defaultTextStyle: TextStyle(color: Colors.white),
                weekendTextStyle: TextStyle(color: Colors.white),
                selectedDecoration: BoxDecoration(
                  color: Color(0xFF2BEE79),
                  shape: BoxShape.circle,
                ),
                selectedTextStyle: TextStyle(color: Colors.black),
                todayDecoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            25.h,
            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Text(
                DateFormat.yMMMd('en_US').format(provider.selectedDate),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            10.h,
            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Text(
                '$completed/${tasks.length}  Habit Completed ',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            20.h,
            Expanded(
              child: Container(
                child: dailyTasks.isEmpty
                    ? Center(
                        child: Text(
                          "No habits for this day",
                          style: TextStyle(color: Colors.grey),
                        ),
                      )
                    : ListView.builder(
                        itemCount: dailyTasks.length,
                        itemBuilder: (context, index) {
                          final task = dailyTasks[index];
                          return Column(
                            children: [
                              ListTile(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => Details(task: task),
                                  ),
                                ),
                                leading: CircleAvatar(
                                  radius: 20,
                                  backgroundColor: task.isCompleted
                                      ? Colors.green.shade900
                                      : Color(0xC8535252),
                                  child: Icon(
                                    task.icon,
                                    size: 20,
                                    color: task.isCompleted
                                        ? Color(0xFF2BEE79)
                                        : Colors.grey,
                                  ),
                                ),

                                title: Text(
                                  task.title,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18,
                                  ),
                                ),
                                subtitle: Text(
                                  task.subTitle,
                                  style: TextStyle(
                                    color: task.isDeleted
                                        ? Colors.redAccent
                                        : Colors.grey,
                                    fontSize: 15,
                                  ),
                                ),
                                trailing: Switch(
                                  value: task.isCompleted,
                                  activeColor: Colors.white,
                                  activeTrackColor: Colors.green,
                                  inactiveThumbColor: Colors.white,
                                  inactiveTrackColor: Colors.white10,
                                  onChanged: null,
                                ),
                              ),
                              Divider(
                                height: 0,
                                thickness: 2,
                                color: Colors.white10,
                                indent: 15,
                                endIndent: 15,
                              ),
                            ],
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

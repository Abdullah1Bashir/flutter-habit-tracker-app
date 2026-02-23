import 'package:add_habits/features/habits/Screen/details_screen.dart';
import 'package:flutter/material.dart';
import '../../../core/Extension/space_exs.dart';
import '../models/task.dart';

class TaskWidget extends StatelessWidget {
  const TaskWidget({super.key, required this.task, required this.onChange});
  final Task task;
  final ValueChanged<bool> onChange;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Card(
            shadowColor: Colors.black,
            elevation: 0,
            color: Colors.white.withOpacity(0.06),
            clipBehavior: Clip.antiAlias,
            margin: EdgeInsets.symmetric(vertical: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(13),
            ),
            child: ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Details(task: task)),
                );
              },
              contentPadding: EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              leading: Padding(
                padding: EdgeInsets.only(left: 8),
                child: CircleAvatar(
                  backgroundColor: Colors.white10,
                  child: Icon(task.icon, color: task.color),
                ),
              ),
              title: Text(
                task.title,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
              ),
              subtitle: Row(
                children: [
                  Icon(
                    Icons.local_fire_department,
                    size: 15,
                    color: task.streak > 0
                        ? Colors.orange.shade700
                        : Colors.white54,
                  ),
                  4.w,
                  Text(
                    (!task.isCompleted || task.streak == 0)
                        ? "Start your streak!"
                        : task.streak == 1
                        ? "1 day streak"
                        : "${task.streak} days streak",
                    style: TextStyle(
                      color: task.isCompleted
                          ? Colors.orange.shade700
                          : Colors.white54,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              trailing: Switch(
                value: task.isCompleted,
                activeColor: Colors.white,
                activeTrackColor: Colors.white10,
                inactiveThumbColor: Colors.white,
                inactiveTrackColor: Colors.white10,
                onChanged: onChange,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

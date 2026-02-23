import 'package:add_habits/features/habits/Screen/add_task_screen.dart';
import 'package:add_habits/features/habits/Screen/archive_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/Extension/space_exs.dart';
import '../../../provider/task_provider.dart';
import '../Widget/bar_graph.dart';
import '../Widget/buttons/custom_button.dart';
import '../Widget/my_heat_map.dart';
import '../models/task.dart';

class Details extends StatelessWidget {
  final Task task;
  const Details({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    double _ = task.durationInMinutes / 60;
    final provider = context.watch<TaskProvider>();
    final size = MediaQuery.of(context).size;
    final isSmallDevice = size.width < 360;
    final horizontalPadding = size.width * 0.05;
    final verticalSpacing = size.height * 0.02;
    final weeklyData = provider.getWeeklyData(task);

    final heatMapData = context.read<TaskProvider>().getHeatMapData(task);

    return Scaffold(
      backgroundColor: Color(0xFF113011),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Color(0xFF113011),
              iconTheme: IconThemeData(color: Colors.white),
              pinned: true,
              title: Text("DETAILS", style: TextStyle(color: Colors.white70)),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddTaskScreen(task: task),
                      ),
                    );
                  },
                  child: Text(
                    "Edit",
                    style: TextStyle(color: Colors.green, fontSize: 16),
                  ),
                ),
              ],
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white10,
                          radius: isSmallDevice
                              ? size.width * 0.055
                              : size.width * 0.065,
                          child: Icon(
                            task.icon,
                            color: Colors.green,
                            size: isSmallDevice ? 18 : 24,
                          ),
                        ),
                        SizedBox(width: size.width * 0.04),
                        Expanded(
                          child: Text(
                            task.title,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: isSmallDevice ? 22 : 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    10.h,
                    RichText(text: TextSpan(
                      children: [
                        TextSpan(text: "Daily Goals :",style: TextStyle(
                      color: Colors.grey,
                      fontSize: isSmallDevice ? 14 : 16,
                    ),),
                        TextSpan(text:
                          task.subTitle,
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: isSmallDevice ? 14 : 16,
                          ),
                        )
                      ]
                    )),

                    SizedBox(height: verticalSpacing),
                    Divider(color: Colors.white10),
                    SizedBox(height: verticalSpacing),

                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.local_fire_department,
                            iconColor: Colors.green,
                            title: "CURRENT",
                            value: "${task.streak}",
                            subtitle: "🔥 ${task.streak} Day Streak",
                            size: size,
                          ),
                        ),
                        SizedBox(width: size.width * 0.03),
                        Expanded(
                          child: _buildStatCard(
                            icon: Icons.emoji_events,
                            iconColor: Colors.amber,
                            title: "BEST",
                            value: "${task.bestStreak}",
                            subtitle: "🏆 ${task.bestStreak} Best Record",
                            size: size,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: verticalSpacing * 1.5),
                    Text(
                      "Weekly Progress",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isSmallDevice ? 18 : 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: verticalSpacing),

                    SizedBox(
                      height: 250,
                      child: BarGraph(
                        weeklySummary: weeklyData,
                        unit: task.unit,
                      ),
                    ),

                    SizedBox(height: verticalSpacing * 1.5),
                    Divider(color: Colors.white10),
                    SizedBox(height: verticalSpacing),

                    Text(
                      "History",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isSmallDevice ? 16 : 18,
                      ),
                    ),
                    SizedBox(height: verticalSpacing),

                    HabitHeatMap(data: heatMapData, activeColor: Colors.green),

                    SizedBox(height: verticalSpacing * 2),

                    CustomButton(
                      text: "Archive Habit",
                      onTap: () {
                        provider.archiveTask(task);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ArchiveScreen(),
                          ),
                        );
                      },
                      height: size.height * 0.07,
                      width: double.infinity,
                      color: Colors.transparent,
                      icon: Icons.archive_outlined,
                      textStyle: TextStyle(
                        color: Colors.red.shade300,
                        fontWeight: FontWeight.bold,
                        fontSize: isSmallDevice ? 16 : 18,
                      ),
                    ),

                    SizedBox(height: verticalSpacing),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String value,
    required String subtitle,
    required Size size,
  }) {
    final isSmallDevice = size.width < 360;

    return Container(
      height: size.height * 0.18,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white12),
      ),
      padding: EdgeInsets.all(size.width * 0.04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: iconColor, size: isSmallDevice ? 18 : 20),
              SizedBox(width: size.width * 0.015),
              Text(
                title,
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                  fontSize: isSmallDevice ? 12 : 14,
                ),
              ),
            ],
          ),
          Spacer(),
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: isSmallDevice ? 26 : 34,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: size.height * 0.005),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: isSmallDevice ? 10 : 12,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/constants.dart';
import '../../../provider/task_provider.dart';
import '../Widget/buttons/custom_button.dart';

class ArchiveScreen extends StatelessWidget {
  const ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final archivedTasks = provider.archivedTasks;

    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallPhone = screenWidth < 360;

    final horizontalPadding = screenWidth * 0.04;
    final verticalSpacing = screenHeight * 0.015;

    return Scaffold(
      backgroundColor: Color(0xFF113011),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Colors.white),
        title: Text("Archived Habits", style: TextStyle(color: Colors.white)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: verticalSpacing),
              Text(
                "These habits are no longer active, but your history is saved. You can restore them anytime or remove them permanently.",
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: isSmallPhone ? 12 : 14,
                ),
              ),
              SizedBox(height: verticalSpacing * 1.5),
              Expanded(
                child: archivedTasks.isEmpty
                    ? Center(
                        child: Text(
                          "No archived habits",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: isSmallPhone ? 14 : 16,
                          ),
                        ),
                      )
                    : ListView.builder(
                        physics: BouncingScrollPhysics(),
                        itemCount: archivedTasks.length,
                        itemBuilder: (context, index) {
                          final task = archivedTasks[index];
                          return _buildTaskCard(
                            context,
                            task,
                            provider,
                            screenWidth,
                            screenHeight,
                            isSmallPhone,
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTaskCard(
    BuildContext context,
    dynamic task,
    TaskProvider provider,
    double screenWidth,
    double screenHeight,
    bool isSmallPhone,
  ) {
    final horizontalPadding = screenWidth * 0.02;
    final verticalSpacing = screenHeight * 0.015;

    return Padding(
      padding: EdgeInsets.only(bottom: verticalSpacing),
      child: Card(
        elevation: 4,
        color: Colors.white.withOpacity(0.08),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: EdgeInsets.all(horizontalPadding),
          child: Column(
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  height: screenWidth * 0.12,
                  width: screenWidth * 0.12,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    task.icon,
                    color: task.color,
                    size: screenWidth * 0.08,
                  ),
                ),
                title: Text(
                  task.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: isSmallPhone ? 16 : 18,
                  ),
                ),
                subtitle: Text(
                  "Archived ${DateFormat('MMM d, yyyy').format(task.createdAtDate)}",
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: isSmallPhone ? 12 : 13,
                  ),
                ),
              ),
              Divider(color: Colors.white10, height: verticalSpacing),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: CustomButton(
                      text: "Delete",
                      icon: Icons.delete_outline,
                      onTap: () {
                        deleteSingleTask(
                          context,
                          onConfirm: () => provider.softDeleteTask(task),
                        );
                      },
                      height: screenHeight * 0.055,
                      width: double.infinity,
                      color: Colors.transparent,
                      textStyle: TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.w600,
                        fontSize: isSmallPhone ? 13 : 14,
                      ),
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.03),
                  Expanded(
                    flex: 3,
                    child: CustomButton(
                      text: "Restore",
                      icon: Icons.restore,
                      onTap: () => restoreSingleTask(
                        context,
                        onConfirm: () => provider.restoreTask(task),
                      ),
                      height: screenHeight * 0.055,
                      width: double.infinity,
                      color: Color(0xFF2BEE79),
                      textStyle: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: isSmallPhone ? 13 : 14,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: verticalSpacing),
            ],
          ),
        ),
      ),
    );
  }
}

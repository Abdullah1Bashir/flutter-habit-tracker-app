import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:image_picker/image_picker.dart';
import '../../../provider/task_provider.dart';
import '../Widget/task_widget.dart';
import 'add_task_screen.dart';
import 'archive_screen.dart';
import 'history_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _showPickOptions(BuildContext context) {
    final provider = context.read<TaskProvider>();
    showModalBottomSheet(
      backgroundColor: Color(0xFF113011),
      context: context,
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.photo_library, color: Colors.white),
              title: Text("Gallery", style: TextStyle(color: Colors.white)),
              onTap: () {
                provider.pickProfileImage(ImageSource.gallery);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.camera_alt, color: Colors.white),
              title: Text("Camera", style: TextStyle(color: Colors.white)),
              onTap: () {
                provider.pickProfileImage(ImageSource.camera);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TaskProvider>();
    final tasks = provider.dailyTasks;
    final completed = tasks.where((t) => t.isCompleted).length;
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;
    final horizontalPadding = isTablet ? size.width * 0.15 : 16.0;
    final topPadding = size.height * 0.02;
    final avatarSize = isTablet ? 60.0 : 45.0;
    final fabSize = isTablet ? 70.0 : 56.0;
    final titleFontSize = isTablet ? 34.0 : 28.0;
    final dateFontSize = isTablet ? 20.0 : 16.0;
    final progressHeight = isTablet ? 12.0 : 8.0;
    final slidableIconSize = isTablet ? 28.0 : 24.0;

    return Scaffold(
      backgroundColor: Color(0xFF113011),
      floatingActionButton: SizedBox(
        height: fabSize,
        width: fabSize,
        child: FloatingActionButton(
          shape: CircleBorder(),
          backgroundColor: Color(0xFF2BEE79),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddTaskScreen()),
          ),
          child: Icon(Icons.add, color: Colors.black, size: fabSize * 0.4),
        ),
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Color(0xFF113011),
              pinned: true,
              leading: GestureDetector(
                onTap: () => _showPickOptions(context),
                child: Padding(
                  padding: EdgeInsets.only(left: horizontalPadding / 4),
                  child: CircleAvatar(
                    radius: avatarSize / 2,
                    backgroundColor: Colors.white24,
                    backgroundImage: provider.profileImage != null
                        ? FileImage(provider.profileImage!)
                        : null,
                    child: provider.profileImage == null
                        ? Icon(
                            Icons.person,
                            size: avatarSize * 0.5,
                            color: Colors.white,
                          )
                        : null,
                  ),
                ),
              ),
              title: Text(
                "Today's Habit",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: titleFontSize * 0.8,
                ),
              ),
              actions: [
                IconButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ArchiveScreen()),
                  ),
                  icon: Icon(
                    Icons.archive,
                    color: Colors.white,
                    size: slidableIconSize,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => HistoryScreen()),
                  ),
                  icon: Icon(
                    Icons.calendar_today,
                    color: Colors.white,
                    size: slidableIconSize,
                  ),
                ),
              ],
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: topPadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      DateFormat('EEEE, MMM d').format(provider.selectedDate),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: titleFontSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "You have completed $completed of ${tasks.length} habits today",
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: dateFontSize,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 20),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: tasks.isEmpty ? 0 : completed / tasks.length,
                        backgroundColor: Colors.white24,
                        minHeight: progressHeight,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Color(0xFF2BEE79),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: 20,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final task = tasks[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Slidable(
                      key: ValueKey(task.id),
                      endActionPane: ActionPane(
                        motion: DrawerMotion(),
                        children: [
                          SlidableAction(
                            onPressed: (_) => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddTaskScreen(task: task),
                              ),
                            ),
                            icon: Icons.edit,
                            label: 'Edit',
                            backgroundColor: Colors.blue.withOpacity(0.2),
                            foregroundColor: Colors.blue,
                          ),
                          SlidableAction(
                            onPressed: (_) => provider.archiveTask(task),
                            icon: Icons.archive,
                            label: 'Archive',
                            backgroundColor: Colors.orange.withOpacity(0.2),
                            foregroundColor: Colors.orange,
                          ),
                        ],
                      ),
                      child: TaskWidget(
                        task: task,
                        onChange: (val) =>
                            provider.toggleTask(task, val),
                      ),
                    ),
                  );
                }, childCount: tasks.length),
              ),
            ),
            SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }
}

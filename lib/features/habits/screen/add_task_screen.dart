import 'package:add_habits/features/habits/Widget/buttons/custom_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../core/Extension/space_exs.dart';
import '../../../provider/task_provider.dart';
import '../Widget/buttons/colors_button.dart';
import '../Widget/buttons/icons_container.dart';
import '../Widget/fileds/custom_text_field.dart';
import '../models/task.dart';

class AddTaskScreen extends StatefulWidget {
  final Task? task;
  const AddTaskScreen({super.key, this.task});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  String activeUnit = "h";
  int currentAmount = 0;
  Duration selectedDuration = Duration.zero;
  late TextEditingController titleController;
  late TextEditingController desController;
  int selectedIconIndex = 0;
  int selectedColorIndex = 0;

  final List<IconData> habitIcons = [
    Icons.fitness_center,
    Icons.menu_book,
    Icons.water_drop,
    Icons.self_improvement,
    Icons.directions_run,
    Icons.nightlight_round,
    Icons.local_florist,
    Icons.code,
    Icons.palette,
    Icons.add,
  ];
  final List<IconData> extraIcons = [
    Icons.pool,
    Icons.directions_bike,
    Icons.self_improvement,
    Icons.music_note,
    Icons.pets,
    Icons.shopping_basket,
    Icons.brush,
    Icons.camera_alt,
    Icons.mediation,
    Icons.bathtub,
    Icons.restaurant,
    Icons.coffee,
    Icons.work,
    Icons.laptop_mac,
    Icons.book,
    Icons.castle,
  ];
  final List<Color> colors = [
    Colors.redAccent,
    Colors.green,
    Colors.blueAccent,
    Colors.pinkAccent,
    Colors.purpleAccent,
    Colors.amber,
    Colors.deepPurple,
    Colors.yellowAccent,
    Colors.indigoAccent,
    Colors.white,
  ];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Color(0xFF113011),
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
          backgroundColor: Colors.transparent,
          title: Text(
            widget.task == null ? "New Habit" : "Edit Habit",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          actions: [
            TextButton(
              onPressed: _handleSave,
              child: Text(
                "Save",
                style: TextStyle(
                  color: Color(0xFF2BEE79),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSectionTitle("Habit Title"),
                12.h,
                CustomTextFiled(
                  controller: titleController,
                  hintText: "e.g. Reading Book...",
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.08),
                ),
                24.h,
                _buildRichTitle("Description", "(Optional)"),
                12.h,
                CustomTextFiled(
                  maxLines: 3,
                  controller: desController,
                  hintText: "Add details about your habit...",
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.08),
                ),
                32.h,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: () {
                        activeUnit = "h";
                        _showTimePicker(context);
                      },
                      child: Text(
                        "Time",
                        style: TextStyle(
                          color: activeUnit == "h"
                              ? Colors.green
                              : Colors.white,
                        ),
                      ),
                    ),
                    Spacer(),
                    TextButton(
                      onPressed: () {
                        activeUnit = "L";
                        _showWaterPicker(context);
                      },
                      child: Text(
                        "GLASS",
                        style: TextStyle(
                          color: activeUnit == "L" ? Colors.blue : Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                32.h,
                _buildSectionTitle("Category Color"),
                12.h,
                ColorsButton(
                  colors: colors,
                  selectedIndex: selectedColorIndex,
                  onColorSelected: (index) {
                    HapticFeedback.selectionClick();
                    setState(() => selectedColorIndex = index);
                  },
                ),
                32.h,
                _buildSectionTitle("Habit Icon"),
                12.h,
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: habitIcons.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.0,
                  ),
                  itemBuilder: (context, index) {
                    final bool isAddButton = habitIcons[index] == Icons.add;

                    return IconContainer(
                      icon: habitIcons[index],
                      isSelected: !isAddButton && selectedIconIndex == index,
                      onTap: () {
                        HapticFeedback.selectionClick();
                        if (isAddButton) {
                          _showIconPicker(context);
                        } else {
                          setState(() => selectedIconIndex = index);
                        }
                      },
                    );
                  },
                ),
                40.h,
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF2BEE79),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    onPressed: _handleSave,
                    child: Text(
                      widget.task == null ? "Create Habit" : "Update Habit",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                20.h,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildRichTitle(String title, String subtitle) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(text: " "),
          TextSpan(
            text: subtitle,
            style: TextStyle(color: Colors.white54, fontSize: 14),
          ),
        ],
      ),
    );
  }

  void _showIconPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Color(0xFF113011),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              20.h,
              Text(
                "Select an Icon",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              20.h,
              Flexible(
                child: GridView.builder(
                  shrinkWrap: true,
                  itemCount: extraIcons.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 15,
                    crossAxisSpacing: 15,
                  ),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          habitIcons[habitIcons.length - 1] = extraIcons[index];
                          selectedIconIndex = habitIcons.length - 1;
                        });
                        Navigator.pop(context);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white10,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(extraIcons[index], color: Colors.white),
                      ),
                    );
                  },
                ),
              ),
              20.h,
            ],
          ),
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.task?.title ?? "");
    desController = TextEditingController(text: widget.task?.subTitle ?? "");

    if (widget.task != null) {
      selectedColorIndex = colors.indexWhere(
        (c) => c.value == widget.task!.colorValue,
      );
      selectedIconIndex = habitIcons.indexWhere(
        (i) => i.codePoint == widget.task!.iconCodePoint,
      );
      if (selectedColorIndex == -1) selectedColorIndex = 0;
      if (selectedIconIndex == -1) selectedIconIndex = 0;
    }
  }

  void _handleSave() {
    if (titleController.text.trim().isEmpty) return;

    context.read<TaskProvider>().saveHabit(
      existingTask: widget.task,
      title: titleController.text.trim(),
      subTitle: desController.text.trim(),
      iconCode: habitIcons[selectedIconIndex].codePoint,
      colorVal: colors[selectedColorIndex].value,
      amount: currentAmount,
      unit: activeUnit,
    );

    Navigator.pop(context);
  }

  @override
  void dispose() {
    titleController.dispose();
    desController.dispose();
    super.dispose();
  }

  void _showTimePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        Duration tempDuration = Duration(minutes: 30);

        return Container(
          padding: EdgeInsets.all(20),
          height: 350,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            color: Colors.black,
          ),
          child: Column(
            children: [
              Expanded(
                child: CupertinoTimerPicker(
                  backgroundColor: Colors.white,
                  mode: CupertinoTimerPickerMode.hm,
                  initialTimerDuration: tempDuration,
                  onTimerDurationChanged: (Duration newDuration) {
                    tempDuration = newDuration;
                  },
                ),
              ),
              const SizedBox(height: 20),
              CustomButton(
                text: "Select",
                onTap: () {
                  setState(() {
                    selectedDuration = tempDuration;
                    currentAmount = tempDuration.inMinutes;
                    activeUnit = "h";
                  });
                  Navigator.pop(context);
                },
                height: 50,
                width: double.infinity,
                color: Colors.white,
                icon: Icons.check,
                textStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showWaterPicker(BuildContext context) {
    int tempIndex = 0;

    showModalBottomSheet(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Container(
          padding: EdgeInsets.all(20),
          height: 350,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            color: Colors.black,
          ),
          child: Column(
            children: [
              Container(width: 40, height: 5, color: Colors.white24),
              20.h,
              Text(
                "How many glasses of water?",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              20.h,
              Expanded(
                child: CupertinoPicker(
                  backgroundColor: Colors.grey,
                  itemExtent: 40,
                  onSelectedItemChanged: (index) {
                    tempIndex = index;
                  },
                  children: List.generate(
                    20,
                    (index) => Center(
                      child: Text(
                        "${index + 1} Glass",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              20.h,
              CustomButton(
                text: "Select",
                onTap: () {
                  setState(() {
                    currentAmount = tempIndex + 1;
                    activeUnit = "L";
                  });
                  Navigator.pop(context);
                },
                height: 50,
                width: double.infinity,
                color: Colors.white,
                icon: Icons.check,
                textStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

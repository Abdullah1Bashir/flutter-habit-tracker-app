import 'package:flutter/material.dart';

class Calendar extends StatelessWidget {
  final List<bool?> days;

  const Calendar({super.key, required this.days});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final containerWidth = screenWidth * 0.95;
    final containerHeight = screenHeight * 0.35;
    final padding = screenWidth * 0.04;
    final gridSpacing = screenWidth * 0.015;
    final legendBoxSize = screenWidth * 0.04;
    final legendSpacing = screenWidth * 0.015;
    final _ = (containerWidth - gridSpacing * 6) / 7 / 2;

    return Center(
      child: Container(
        width: containerWidth,
        height: containerHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white10,
        ),
        padding: EdgeInsets.all(padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Last 28 days",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: screenWidth * 0.04,
                  ),
                ),
                Spacer(),
                Container(
                  height: legendBoxSize,
                  width: legendBoxSize,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                SizedBox(width: legendSpacing),
                Text(
                  "Done",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: screenWidth * 0.035,
                  ),
                ),
                SizedBox(width: legendSpacing * 2),
                Container(
                  height: legendBoxSize,
                  width: legendBoxSize,
                  decoration: BoxDecoration(
                    color: Colors.white12,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                SizedBox(width: legendSpacing),
                Text(
                  "Missed",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: screenWidth * 0.035,
                  ),
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.02),

            SizedBox(
              height: containerHeight - padding * 2 - screenHeight * 0.05,
              child: GridView.builder(
                physics: NeverScrollableScrollPhysics(),
                itemCount: days.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  crossAxisSpacing: gridSpacing,
                  mainAxisSpacing: gridSpacing,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  Color cellColor;
                  if (days[index] == true) {
                    cellColor = Colors.green;
                  } else if (days[index] == false) {
                    cellColor = Colors.white12;
                  } else {
                    cellColor = Colors.black26;
                  }

                  return Container(
                    decoration: BoxDecoration(
                      color: cellColor,
                      shape: BoxShape.circle,
                      border: index == 24
                          ? Border.all(color: Colors.green, width: 2)
                          : null,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

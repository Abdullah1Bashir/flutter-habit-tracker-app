import 'package:flutter/material.dart';

class HabitHeatMap extends StatelessWidget {
  final List<bool> data;
  final Color activeColor;

  const HabitHeatMap({
    super.key,
    required this.data,
    required this.activeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Last 28 Days",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  Container(width: 17, height: 17,decoration: BoxDecoration(borderRadius: BorderRadius.circular(3),color: activeColor,),),
                  SizedBox(width: 4),
                  Text(
                    "Done",
                    style: TextStyle(color: Colors.white38, fontSize: 14),
                  ),
                  SizedBox(width: 10),
                  Container(width: 17, height: 17,decoration: BoxDecoration(borderRadius: BorderRadius.circular(3),color: Colors.white10,),),
                  SizedBox(width: 4),
                  Text(
                    "Missed",
                    style: TextStyle(color: Colors.white38, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: 28,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
            ),
            itemBuilder: (context, index) {
              bool isDone = data[index];
              return AnimatedContainer(
                duration: Duration(milliseconds: 300),
                decoration: BoxDecoration(
                  color: isDone ? activeColor : Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: index == 27
                        ? activeColor.withOpacity(0.5)
                        : Colors.transparent,
                    width: 1,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

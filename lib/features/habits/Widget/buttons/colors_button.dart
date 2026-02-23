import 'package:flutter/material.dart';

class ColorsButton extends StatelessWidget {
  final List<Color> colors;
  final int selectedIndex;
  final Function(int) onColorSelected;

  const ColorsButton({
    super.key,
    required this.colors,
    required this.selectedIndex,
    required this.onColorSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(colors.length, (index) {
          return GestureDetector(
            onTap: () => onColorSelected(index),
            child: Container(
              margin: EdgeInsets.only(right: 10),
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colors[index],
                shape: BoxShape.circle,
                border: selectedIndex == index
                    ? Border.all(color: Colors.white, width: 5)
                    : null,
              ),
              child: selectedIndex == index
                  ? Icon(Icons.check, color: Colors.white)
                  : null,
            ),
          );
        }),
      ),
    );
  }
}

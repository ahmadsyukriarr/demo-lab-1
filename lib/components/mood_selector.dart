import 'package:flutter/material.dart';

class MoodItem{ //Class
  final String emotion;
  final Color color;


  const MoodItem({
    required this.emotion, 
    required this.color
    });
}

class MoodSelector extends StatefulWidget { //StatefulWidget
  const MoodSelector({super.key});

  @override
  State<MoodSelector> createState() => _MoodSelectorState();
}

class _MoodSelectorState extends State<MoodSelector> {
  // declare the list of moods as a constant list of MoodItem objects
  final List<MoodItem> _moods = const[
    MoodItem(emotion: 'Happy', color: Colors.green),
    MoodItem(emotion: 'Sad', color: Colors.blueAccent),
    MoodItem(emotion: 'Angry', color: Colors.redAccent),
    MoodItem(emotion: 'Excited', color: Colors.orangeAccent),
    MoodItem(emotion: 'Relaxed', color: Colors.purpleAccent),
  ];

  // ? int? means that the variable can be null, so we can use it to represent the case where no mood is selected
  int? _selectedIndex; // declare a variable to keep track of the selected mood index

  void _selectedMood(int index) { // define a function to update the selected mood index
    setState(() {
      _selectedIndex = index;
    });
  }

  // adding _ in front of the function name to make it private to the class
  void _clearMood() { // define a function to clear the selected mood index
    setState(() {
      _selectedIndex = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          "How are you feeling?",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: List.generate(_moods.length, (index) {
            final mood = _moods[index];
            final bool isSelected = _selectedIndex == index;

            final bool isDark = Theme.of(context).brightness == Brightness.dark;

            return ChoiceChip(
              label: Text(mood.emotion),
              selected: isSelected,
              onSelected: (_) => _selectedMood(index),

              // fill colour
              selectedColor: mood.color,
              backgroundColor: Colors.transparent,
              showCheckmark: false, // optional: hides the tick so the text stays centred

              // text colour: black in light mode, white in dark mode (only when selected)
              labelStyle: TextStyle(
                color: isSelected
                    ? (isDark ? Colors.white : Colors.black)
                    : (isDark ? Colors.white70 : Colors.black87),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),

              side: BorderSide(
                color: isSelected ? mood.color : Colors.grey,
                width: isSelected ? 2.0 : 1.0,
              ),
            );
          }),
        ),
        const SizedBox(height: 20),
        if (_selectedIndex != null) ...[
          TextButton(
            onPressed: _clearMood,
            child: const Text("Clear selection"),
          ),
        ] else
          const Text(
            "Tap a mood to select it",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
      ],
    );
  }
}
import "package:flutter/material.dart";

class Block extends StatelessWidget {
  const Block(
    this.title, 
    this.image, {
      super.key, 
      required this.colour, 
      this.number = 0
    }); //when click to statelesswidget, it expect the super.key to be passed in the constructor, so we add it here

  final String title;
  final String image;
  final Color colour;
  final int number;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 100,
      padding: const EdgeInsets.all(16),
      //decoration: const BoxDecoration(color: Colors.yellow), //Hardcoded color. The colour parameter is received and stored, but never used.
      decoration: BoxDecoration(
        color: colour,
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(20),),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
                image,
                width: 50,
            ),
            const SizedBox(height: 10),
            Text(title), //cannot be const because it's dynamic, it will be passed in the constructor
            const SizedBox(height: 10),
            Text("$number"), //cannot be const because it's dynamic, it will be passed in the constructor
          ],
      ),
    );
  } //build context
}
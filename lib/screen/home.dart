import 'package:flutter/material.dart';
import 'package:demo_lab_1/components/block.dart';
import 'package:demo_lab_1/components/mood_selector.dart';

class HomePage extends StatelessWidget{
  const HomePage({
    super.key, 
    required this.isDarkMode, 
    required this.onToggleTheme,
    required this.someBar,
    });

  final bool isDarkMode;
  final void Function() onToggleTheme;
  final Widget someBar;

  void doSomething() {
    print("Button pressed!");
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
        appBar: AppBar(
          leading:  IconButton(
            onPressed: doSomething, 
            icon: const Icon(Icons.menu),
          ),
          backgroundColor: Colors.blue,
          title: const Text("Profile"),
          actions:[
            IconButton(
              icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: onToggleTheme,
            )
          ]
        ),
        body: Center(
          child: Column(
            children: [
              const SizedBox(
                height: 15.0,
                //child: Text('Hello, Guys!'),
              ),
              ClipOval(
                child: Image.asset(
                  'assets/image/hit_chan.jpg',
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 15.0),
              const Text(
                'Hitler Chan',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 128, 2, 150),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.lightBlue,
                  borderRadius: BorderRadius.circular(88.888),
                ),
                /*child: const Text(
                  'My Profile',
                  style: TextStyle(color: Colors.white),
                ),*/
                child: const Row(// will fill up entire screen
                  mainAxisSize: MainAxisSize.min, //squishes everything down, doesn't extends.
                  children: [
                    Icon( Icons.school, size: 15, color: Colors.yellow),
                    SizedBox(width: 6),
                    Text("Student", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),),
                  ]
                )
              ),
              
              const SizedBox(height: 15.0),//sizedbox for mood selector
              const MoodSelector(),

              const SizedBox(height: 15.0),//sizedbox for blocks
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    Block(
                      "W Wordle",
                      "assets/image/swas.png", 
                      colour: Colors.red, 
                      number: 19,
                    ),
                    Block(
                      "some dummy text",
                      "assets/image/hit_chan.jpg",
                      colour: Colors.green,
                    ),
                    Block(
                      "bla bla bla",
                      "assets/image/hit_chan.jpg",
                      colour: Colors.blue,
                    ),
                    Block(
                      "bla bla bla",
                      "assets/image/hit_chan.jpg",
                      colour: Colors.purpleAccent,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: someBar,
      );

}}
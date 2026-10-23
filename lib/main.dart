import 'package:flutter/material.dart';

void main(){
  runApp(const Towa());
}

// Defining a placeholder function so doSomething exists
void doSomething() {
  print("Button pressed!");
}

class Towa extends StatelessWidget{
  const Towa({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          leading: const IconButton(onPressed: doSomething, icon: Icon(Icons.menu)),
          backgroundColor: Colors.blue,
          title: const Text("Profile")
        ),
        body: const Center(
          child: Column(
            children: [
              SizedBox(height: 20.1, child: Text('Hello, World!')),
              CircleAvatar(
                backgroundColor: Colors.grey,
                radius: 100,
                backgroundImage: NetworkImage('https://example.com/profile.jpg'),
              ),
            ]
          )
        ),
      )
    );
  }
}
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
        body: Center(
          child: Column(
            children: [
              const SizedBox(
                height: 20.1,
                //child: Text('Hello, Guys!'),
              ),
              ClipOval(
                child: Image.asset(
                  'assets/image/hit_chan.jpg',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20.0),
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
                    Icon( Icons.school, size: 20, color: Colors.yellow),
                    SizedBox(width: 6),
                    Text("Student", style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),),
                  ]
                )
              ),
              const SizedBox(height: 40.0),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration:BoxDecoration(color:Colors.yellow),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            "assets/image/swas.png",
                            width: 100,
                          ),
                          const SizedBox(height: 10),
                          const Text("W Wordle"),
                          const SizedBox(height: 10),
                          const Text("Masterpiece"),
                        ],
                      )
                    ),
                    /*Container(
                      padding: EdgeInsets.all(16),
                      decoration:BoxDecoration(color:Colors.yellow),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                            "assets/image/swas.png",
                            width: 60,
                          ),
                          const SizedBox(height: 10),
                          const Text("W Wordle"),
                          const SizedBox(height: 10),
                          const Text("Look at this masterpiece"),
                        ],
                      )
                    )*/
                    ]
                    
                )
              )
              
            ],
          ),
        ),
      )
    );
  }
}

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('you have pushed the button this many times',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),

              ),
              Text("$counter",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),

              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FloatingActionButton(onPressed:(){
                    setState(() {
                      counter++;
                    });
                  },
                    child: Icon(Icons.add),
                  ),
                  FloatingActionButton(onPressed: (){
                    setState(() {
                      counter--;
                    });
                  },
                    child: Icon(Icons.remove),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

    );
  }
}

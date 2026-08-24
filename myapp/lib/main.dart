import 'package:flutter/material.dart';  //import the flutter UI library 

void main() => runApp(MyApp()); //App entry point, run MyApp

class MyApp extends StatelessWidget { //A widget with no changing of data

@override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstScreen(


      ),


    );
  
  }
} 
class FirstScreen extends StatelessWidget{
  
@override
  Widget build(BuildContext context) {
    
    return  Scaffold( // basic screen layout R

    appBar: AppBar(title: Text('My first app')),
    body: Center(
      child:  Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.star, size: 40),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(Icons.thumb_up, size: 40),
              Icon(Icons.thumb_down, size: 40),
            ],
          ),
          SizedBox(height: 10),
          Text('Jomel VS Julius'),
          SizedBox(height: 20),
          ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SecondScreen()),
              );
          },
          child: Text('Go to second Screen')
          ),
        ],
       ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Second Screen')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Navigator.pop(context),
        child: Text('Go back')),

      ),
    );
  }
}

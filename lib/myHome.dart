import 'package:flutter/material.dart';

class myHome extends StatefulWidget {
  const myHome({super.key});

  @override
  State<myHome> createState() => _myHomeState();
}

class _myHomeState extends State<myHome> {

  int count = 0;
  void increment(){
    setState(() {
      count++;
    });
  }
  void dicrement(){
    setState(() {
      count--;
      if(count <= 0  ) count = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Demo Counter Apps",),
        backgroundColor:Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          //crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("You have pushed the button this many times:",style: TextStyle(fontSize: 15),),
            Text(count.toString(),style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                FloatingActionButton(
                  onPressed: dicrement,
                  child: const Icon(Icons.remove),
                ),
                SizedBox(width: 1),
                FloatingActionButton(
                  onPressed: increment,
                  child: const Icon(Icons.add),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
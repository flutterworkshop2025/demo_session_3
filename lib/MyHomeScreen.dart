import 'package:flutter/material.dart';

class MyHomeScreen extends StatelessWidget {
  const MyHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            color: Colors.grey[300],
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  margin: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.blue,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black,
                        offset: Offset(-5, 5),
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  width: 200,
                  height: 100,
                  child: Center(
                    child: Text(
                      "This is my first Project",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 10,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    color:Colors.black,
                    child: Row(
                    mainAxisSize: MainAxisSize.max,

                      children: [
                        Container(color: Colors.orange, width: 50, height: 100),
                        SizedBox(width: 10,),
                        Container(color: Colors.cyan, width:50, height: 100,),
                    
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Container(color: Colors.deepPurple, width: 200, height: 100),
              ],
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.amber,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(color: Colors.red, width:50, height: 100,),
                  ),
                  Container(color: Colors.pink, width:50, height: 100,),
              
                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class DobleMeitatScreen extends StatefulWidget {
  const DobleMeitatScreen({super.key});

  @override
  State<DobleMeitatScreen> createState() => _DobleMeitatScreenState();
}

class _DobleMeitatScreenState extends State<DobleMeitatScreen> {

    double valor = 1;

  @override
  Widget build(BuildContext context) {

return Scaffold(
    appBar: AppBar(
        title: Text("Doble i Meitat per Eduard Ramirez"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
    ),

    body: Center(
        child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                Text("Prem el botó que vulguis", style: TextStyle(fontSize: 30),),
                Text("Valor actual: $valor", style: TextStyle(fontSize: 20),)
            ],
        ),
    ),

    floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
            FloatingActionButton(
                onPressed: (){
                    setState(() {
                      valor = valor / 2;
                    });
                },
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                child: Icon(Icons.swipe_down),
                shape: CircleBorder(),
            ),
            SizedBox(width: 15,),

            FloatingActionButton(
                onPressed: (){
                    setState(() {
                      valor = 1;
                    });
                },
                backgroundColor: Colors.yellowAccent,
                foregroundColor: Colors.black,
                child: Icon(Icons.circle_outlined),
                shape: CircleBorder(),
            ),
            SizedBox(width: 15),

            FloatingActionButton(
                onPressed: (){
                    setState(() {
                      valor = valor * 2;
                    });
                },
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                child: Icon(Icons.swipe_up),
                shape: CircleBorder(),
            ),
        ],
    ),
    floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
);
  }
}
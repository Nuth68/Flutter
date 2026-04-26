import 'package:flutter/material.dart';

void lab1() => runApp(HelloWordApp());

class HelloWordApp extends StatelessWidget{
    @override
    Widget build(BuildContext context){
        return MaterialApp(
            home: HelloWordScreen(),
        );
        
    }
}
class HelloWordScreen extends StatelessWidget{
    @override 
    Widget build (BuildContext context){
        return Scaffold(
            appBar: AppBar(
                title: Text('My First App'),
            ),
            body: Center(
                
                child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                        Text('Hello Word',
                        style: TextStyle(
                            fontSize:28,
                            fontWeight: FontWeight.bold,
                        ),
                        ),
                        
                    ],
                        
                )
            ),

        );
    }

    
}


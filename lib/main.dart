import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'First page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  double _height = 1;
  double _width = 1;
  double _radius = 1;


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Builder(
          builder: (context){
            return Center(
                child: Column(
                    children: [
                      Text("Height: $_height"),
                      Slider(
                          value: _height,
                          max: 100,
                          min: 0,
                          onChanged: (double value){
                            setState(() {
                              _height = value;
                            });
                          }
                      ),
                      Text(' Width $_width'),
                      Slider(
                          value: _width,
                          max: 100,
                          min: 0,
                          onChanged: (double value){
                            setState(() {
                              _width = value;
                            });
                          }
                      ),
                      Text("Border Radius: $_radius"),
                      Slider(
                          value: _radius,
                          max: 100,
                          min: 0,
                          onChanged: (double value){
                            setState(() {
                              _radius = value;
                            });
                          }
                      ),



                      Container(
                        width: _width,
                        height: _height,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          border: Border(
                            right: BorderSide(
                              color: Colors.red,
                              width: 1,
                            ),
                            bottom: BorderSide(
                              color: Colors.red,
                              width: 1,
                            ),
                          ),
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(_radius),
                          )
                        ),
                      )
                    ]
                )
            );

          },
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'second_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key : key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: _MyApp(),
    );
  }
}

class _MyApp extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => data_changing_class();
}

class data_changing_class extends State<_MyApp>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text("Showing listView using CardView"),
        ),
      ),
      body: Padding(
          padding: EdgeInsets.all(10),
          child: Container(
            child: ListView.builder(itemCount : 20 , itemBuilder: (context,index){
              return InkWell(
                onTap: (){
                  if(index == 12){
                    Navigator.push(context,
                        MaterialPageRoute(
                            builder: (context) => SecondPage(index: index))
                    );
                  }
                },
                child: Container(
                  height: 50,
                  child:  Card(
                    elevation: 1,
                    child: Padding(
                      padding: EdgeInsets.only(left: 16,right: 16),
                      //  child: Text("Showing data $index"),
                      child: Align(
                        alignment: Alignment(-1 , 0),
                        child: Text("Showing data $index"),
                      ),
                    ),
                  ),
                )
              );
            }),
          ),
      )
    );
  }
}
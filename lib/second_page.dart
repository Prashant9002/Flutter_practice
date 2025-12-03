import 'package:flutter/material.dart';
import 'package:unt01/main.dart';


class SecondPage extends StatelessWidget{
  final int index;
  const SecondPage({Key? key,required this.index}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    print("taken value $index");
    return _SecondPage();
  }
}

class _SecondPage extends StatefulWidget{

  @override
  State<StatefulWidget> createState() => data_changing_class_2();
}

class data_changing_class_2 extends State<_SecondPage>{
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
     return Scaffold(
       backgroundColor: Colors.white,
       bottomNavigationBar: NavigationBar(
         backgroundColor: Colors.white,
         onDestinationSelected: (int index){
           setState(() {
             currentIndex = index;
           });
         },
         indicatorColor: Colors.purple,
         selectedIndex: currentIndex,
         destinations: const <Widget> [
           NavigationDestination(
             selectedIcon: Icon(Icons.home,color: Colors.white,),
             icon: Icon(Icons.home,color: Colors.purple,),
             label: 'Home',
           ),
           NavigationDestination(
             selectedIcon: Icon(Icons.notifications,color: Colors.white),
             icon: Badge(child: Icon(Icons.notifications_sharp,color: Colors.purple,)),
             label: 'Notifications',
           ),
           NavigationDestination(
             selectedIcon: Icon(Icons.messenger,color: Colors.white,),
             icon: Badge(label: Text('2'), child: Icon(Icons.messenger_sharp,color: Colors.purple,)),
             label: 'Messages',
           ),
         ],

       ),


       appBar: AppBar(//AppBar----------------------------------------------------------------------------------
         iconTheme: IconThemeData(
           color: Colors.purple
         ),
         backgroundColor: Colors.white,
         title: Text(
           style: TextStyle(
             color: Colors.purple,
             fontFamily: "Montserrat",
             fontSize: 20,
             fontWeight: FontWeight.bold
           ),
             "Services"),
         leading: IconButton(
             icon: Icon(Icons.density_medium_rounded),
             onPressed: (){
               //TO DO
             },
         ),
       ),
       body: SingleChildScrollView(
         child: Padding(padding: EdgeInsets.only(left: 10,right: 10,bottom: 10),
             child: Column(
               children: [
                 Padding(
                   padding: EdgeInsets.all(10),

                   // This is the searchView------------------------------------------------------------------------------
                   child: TextField(
                     style: TextStyle(
                         color: Colors.purple,
                         fontFamily: "Montserrat",
                         fontWeight: FontWeight.bold
                     ),
                     decoration: InputDecoration(
                         hintText: "Search...",
                         prefixIcon: Icon(
                             color: Colors.purple,
                             Icons.search
                         ),
                         contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                         enabledBorder: OutlineInputBorder(
                           borderRadius: BorderRadius.circular(100),
                           borderSide: BorderSide(
                               color: Colors.purple,
                               width: 1.5
                           ),
                         ),
                         focusedBorder: OutlineInputBorder(
                           borderRadius: BorderRadius.circular(100),
                           borderSide: BorderSide(
                               color: Colors.purple,
                               width: 1.5
                           ),
                         )
                     ),
                     onChanged: (value) {
                       print("User typed: $value");
                     },
                   ),
                 ),

                 Align(
                   alignment: Alignment(-1, 0),
                   child: Padding(padding: EdgeInsets.only(left: 7,bottom: 5),
                   child: Text(
                     "• Course Progression",
                     style: TextStyle(
                       color: Colors.black,
                     ),
                   ))
                 ),
                 // ProgressBar-----------------------------------------------------------------------------------------
                 Padding(padding: EdgeInsets.only(bottom: 10),
                     child: Container(  //Progress bar card
                         height: 80,
                         width: 400,
                         decoration: BoxDecoration(
                           borderRadius: BorderRadius.circular(10),
                           gradient: LinearGradient(
                             colors: [Colors.purple, Colors.blue], // start and end colors
                             begin: Alignment.topLeft, // gradient start point
                             end: Alignment.bottomRight, // gradient end point
                           ),
                         ),
                         child: Column(
                             children: [

                               Padding(
                                   padding: EdgeInsets.all(25),
                                   child: Column(
                                     children: [
                                       Row(
                                         children: [
                                           Text(
                                             style: TextStyle(
                                                 color: Colors.white,
                                                 fontFamily: "Montserrat",
                                                 fontWeight: FontWeight.bold
                                             ),
                                             "• HTML course",
                                           ),
                                           Padding(padding: EdgeInsets.only(left: 160), child: Text(
                                             style: TextStyle(
                                                 color: Colors.white,
                                                 fontFamily: "Montserrat",
                                                 fontWeight: FontWeight.bold
                                             ),
                                             "68%",
                                           ),)
                                         ],
                                       ),
                                       SizedBox(
                                           height: 8,
                                           width: 300,
                                           child: LinearProgressIndicator(
                                             value: 0.6,
                                             valueColor: AlwaysStoppedAnimation(Color(0xFFA03EB0)),
                                             backgroundColor: Colors.grey[300],
                                             borderRadius: BorderRadius.circular(3),
                                           )
                                       )
                                     ],
                                   )
                               )
                             ]
                         )
                     )
                 ),
                 //This the text of section 2_------------------------------------------------------------------------
                 Align(
                     alignment: Alignment(-1, 0),
                     child: Padding(padding: EdgeInsets.only(left: 7,bottom: 5),
                         child: Text(
                           "• Games and Activity",
                           style: TextStyle(
                             color: Colors.purple,
                           ),
                         ))
                 ),

                 //Section game and Activity----------------------------------------------------------------------------

                 Container(
                     child: Row(
                       children: [
                         Card(
                           color: Colors.white,
                           child: Padding(padding: EdgeInsets.all(14),
                             child: ClipRRect(
                                 borderRadius: BorderRadius.circular(2),
                                 child: Image.asset(
                                   'assets/icons/brain.png',
                                   fit: BoxFit.cover,
                                 )
                             ),)
                         ),

                         Card(
                             color: Colors.white,
                             child: Padding(padding: EdgeInsets.all(14),
                               child: ClipRRect(
                                   borderRadius: BorderRadius.circular(2),
                                   child: Image.asset(
                                     'assets/icons/football.png',
                                     fit: BoxFit.cover,
                                   )
                               ),)
                         ),

                         Card(
                             color: Colors.white,
                             child: Padding(padding: EdgeInsets.all(14),
                               child: ClipRRect(
                                   borderRadius: BorderRadius.circular(2),
                                   child: Image.asset(
                                     'assets/icons/books_stack_of_three.png',
                                     fit: BoxFit.cover,
                                   )
                               ),)
                         ),

                         Card(
                             color: Colors.white,
                             child: Padding(padding: EdgeInsets.all(14),
                               child: ClipRRect(
                                   borderRadius: BorderRadius.circular(2),
                                   child: Image.asset(
                                     'assets/icons/form.png',
                                     fit: BoxFit.cover,
                                   )
                               ),)
                         )
                       ],
                     )
                 ),

                 //Text for Featured Card------------------------------------------------------------------------------

                 Align(
                     alignment: Alignment(-1, 0),
                     child: Padding(padding: EdgeInsets.only(left: 7,bottom: 1),
                         child: Text(
                           "• Featured Course",
                           style: TextStyle(
                             color: Colors.purple,
                           ),
                         ))
                 ),

                 //This is the Card------------------------------------------------------------------------------------
                 Padding(padding: EdgeInsets.only(top: 5),
                 child: Container(
                   height: 250,
                   width: 400,
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(10),
                     gradient: LinearGradient(
                       colors: [Colors.blue, Colors.purple], // start and end colors
                       begin: Alignment.topLeft, // gradient start point
                       end: Alignment.bottomRight, // gradient end point
                     ),
                     // border: Border.all(
                     //   color: Colors.blue,
                     //   width: 3
                     // )
                   ),
                   child: Padding(padding: EdgeInsets.all(10),
                       child: Column(
                         children: [
                           Row(
                             children: [
                               Container(
                                   width: 320,
                                   height: 150,
                                   child:ClipRRect(
                                       borderRadius: BorderRadius.circular(4),
                                       child: Image.asset(
                                         'assets/images/TeacherAndKidFlashCards_mid.jpg',
                                         fit: BoxFit.cover,
                                       )
                                   )
                               ),
                               // ClipRRect(
                               //   borderRadius: BorderRadius.circular(10),
                               //   child: Image.asset(
                               //     'TeacherAndKidFlashCards_mid.jpg',
                               //     width: 50,
                               //     height: 50,
                               //     fit: BoxFit.cover,
                               //   )
                               // )
                             ],
                           ),
                           Align(
                               alignment: Alignment(-1,0),
                               child:  Padding(padding: EdgeInsets.only(top: 10),
                                 child: Text(
                                     style: TextStyle(
                                         color: Colors.white,
                                         fontFamily: "Montserrat",
                                         fontWeight: FontWeight.bold
                                     ),
                                     "Hello this is the demonstration of card View\nI think this course is good enough to become ace in exams!!"

                                 ),)
                           )
                         ],
                       )),
                 ),)
               ],
             )
         ),
       )
       );
  }
}

void main(){
  return runApp(const MyApp());
}
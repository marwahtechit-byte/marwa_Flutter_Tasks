import 'package:bottom_nav_bar/searchpage.dart';
import 'package:bottom_nav_bar/settingpage.dart';
import 'package:flutter/material.dart';

import 'accountpage.dart';
import 'homepage.dart';


class Indexpage extends StatefulWidget {
  const Indexpage({super.key});

  State<Indexpage> createState() => _IndexpageState();
}

class _IndexpageState extends State<Indexpage> {
  int _butINdex = 0;

  List<Widget> _pages = [
    const Homepage(),
    const Settingpage(),
    const Accountpage(),
    const Searchpage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( title: Text(_gettittle(_butINdex),style: TextStyle(fontSize: 18,color: Colors.white ),),
      backgroundColor:Colors.blueGrey[900] ,

      ),
      backgroundColor: Colors.blueGrey[100],
      body: IndexedStack(
        index:_butINdex ,
        children:_pages  ,
      ),
      bottomNavigationBar: BottomNavigationBar(
          currentIndex :_butINdex,
        onTap: (index) {
          setState(() {
            _butINdex = index;
          });
        },
      selectedItemColor: Colors.pinkAccent[100],
        unselectedItemColor: Colors.grey,


        items :const [
      BottomNavigationBarItem(
      icon: Icon(Icons.home),
    label: 'الرئيسية'
    ),
        BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'الاعدادات'
        ),
        BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'الحساب'
        ),
        BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'البحث'
        ),
    ],)
    );
  }

  String _gettittle(int index){
    switch (index){
      case 0:
        return 'الصفحة الرئيسية';
      case 1:
        return 'صفحة الاعدادات';
      case 2:
        return 'صفحة الحساب';
      case 3:
        return 'صفحة البحث';
      default :
        return 'صفحة اخرى';

    }
  }
}
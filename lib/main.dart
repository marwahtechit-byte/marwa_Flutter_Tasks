import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TasbihScreen(),
    );
  }
}

class TasbihScreen extends StatefulWidget {
  @override
  _TasbihScreenState createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen> {
  int counter1 = 0;
  int counter2 = 0;
  int counter3 = 0;


  void incres1(){
    setState(() {
      counter1++;
    });
  }
  void incres2(){
    setState(() {
      counter2++;
    });
  }
  void incres3(){
    setState(() {
      counter3++;
    });
  }
  void resetAll() {
    setState(() {
      counter1 = 0;
      counter2 = 0;
      counter3 = 0;

    });
  }



  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.indigo,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("سبحان الله",style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white, ),),
            Text("$counter1",style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green,),),
            const SizedBox(height: 15.0),
            ElevatedButton(onPressed: incres1, child: Text("زيادة")),

            const SizedBox(height: 35.0),
            Text("الحمدلله",style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white, ),),
            Text("$counter2",style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green,),),
            const SizedBox(height: 15.0),
            ElevatedButton(onPressed: incres2, child: Text("زيادة")),
            const SizedBox(height: 35.0),

            Text("لا اله الا الله",style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white, ),),
            Text("$counter3",style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green,),),
            const SizedBox(height: 15.0),
            ElevatedButton(onPressed: incres3, child: Text("زيادة")),
            const SizedBox(height: 50.0),
            Align(
              alignment: Alignment.bottomLeft,
              child: ElevatedButton(
                onPressed: resetAll,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black12,
                  foregroundColor: Colors.white,

                  padding: const EdgeInsets.symmetric(
                      horizontal: 40.0, vertical: 15.0),
                ),
                child: const Text('تصفير الكل'),
              ),
            ),
          ],
        ),

    );
  }
}
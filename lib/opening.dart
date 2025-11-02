import 'package:flutter/material.dart';
import 'package:flutter_swipe_button/flutter_swipe_button.dart';
 class Opening extends StatefulWidget {
  const Opening({super.key});

  @override
  State<Opening> createState() => _OpeningState();
}

class _OpeningState extends State<Opening> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.all(10),
        child:Column(
          children: [
          Expanded(
          child: Column(
           mainAxisAlignment: MainAxisAlignment.center,
           crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Image.asset("images/icon.png")
              ),
              SizedBox(height: 5,),
              Center(
                child: Text("Stay Organized, Stay Ahead",style: TextStyle(color: Colors.white,fontSize: 15),),
              ),
            ],
        ),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: SwipeButton(
          activeTrackColor: const Color(0xFF006D3D),
          activeThumbColor: Colors.white,
          borderRadius: BorderRadius.circular(30),
          height: 50,
          width: 200,
          child: Text("       Get Started",style: TextStyle(color: Colors.white,),),
          onSwipe: () {
            Navigator.of(context).pushNamed("signup");
          },
        ),
        )
     ])
      ),
    );
  }
}
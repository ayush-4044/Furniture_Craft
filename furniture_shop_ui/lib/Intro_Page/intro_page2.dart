import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../main.dart';
import 'intro_page3.dart';

class IntroPage2 extends StatelessWidget {
  const IntroPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return  WillPopScope(
      onWillPop: () async{
        if (Platform.isAndroid) {
          SystemNavigator.pop();
        } else if (Platform.isIOS) {
          exit(0);
        }
        return false;
      },
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Center(
                  child: Image.asset("images/intro2.png")),
              SizedBox(height: 150,),
              Padding(
                padding:  EdgeInsets.symmetric(horizontal: 30.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                        onTap : (){
                          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>MainScreen()));
                        },
                        child: Text("Skip",style: TextStyle(color: Color(0xFF828A89)),)),
                    CircleAvatar(
                      minRadius: 30,
                      backgroundColor:  Color(0xFF00897B), // ,
                      child: IconButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (_)=>IntroPage3()));
                      }, icon: Icon(Icons.arrow_forward_ios,color: Colors.white,)),
                    )
                  ],
                ),
              )
            ],
          ),
        )
      ),
    );
  }
}

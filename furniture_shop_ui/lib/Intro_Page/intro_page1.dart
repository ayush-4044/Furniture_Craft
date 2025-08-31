import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:furniture_shop_ui/Intro_Page/intro_page2.dart';
import 'package:furniture_shop_ui/main.dart';

class IntroPage1 extends StatelessWidget {
  const IntroPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return  WillPopScope(
      onWillPop: () async {
        if (Platform.isAndroid) {
          SystemNavigator.pop();
        } else if (Platform.isIOS) {
          exit(0);
        }
        return false ;
      },
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Center(
                  child: Image.asset("images/intro1.png")),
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
                        Navigator.push(context, MaterialPageRoute(builder: (_)=>IntroPage2()));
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

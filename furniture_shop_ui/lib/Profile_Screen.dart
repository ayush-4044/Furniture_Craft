import 'package:flutter/material.dart';
import 'package:furniture_shop_ui/setting_screen.dart';
import 'package:furniture_shop_ui/sign_in.dart';

import 'main.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final List<Map<String, dynamic>> profileItem = [
    {'icon': Icons.person_2_outlined, 'title': "Profile"},
    {'icon': Icons.wallet, 'title': "Payment Methods"},
    {'icon': Icons.history, 'title': "Order History"},
    {'icon': Icons.delivery_dining, 'title': "Delivery Address"},
    {'icon': Icons.support, 'title': "Support Center"},
    {'icon': Icons.policy, 'title': "Legal Policy"},
  ];
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: () async {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => MainScreen()),
      );
      return false;
      },
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50.0,left: 20,right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => MainScreen()),
                        );
                      },
                      child: CircleAvatar(
                        radius: 25,
                        backgroundColor: Color(0xFFF0F0F2),
                        child: Icon(Icons.arrow_back),
                      ),
                    ),
                    Text(
                      "Profile",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                    IconButton(onPressed: (){
                      Navigator.push(context, MaterialPageRoute(builder: (_)=>SettingScreen()));
                    }, icon: Icon(Icons.settings))
                  ],
                ),
              ),
              SizedBox(height: 25),
              Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage("images/user.jpg"),
                  ),
                  Positioned(
                    top: 80,
                    left: 70,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 7,
                        backgroundColor: Colors.lightGreen,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Text(
                "Ayush Hirpara",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Text(
                "ayush123@gmail.com",
                style: TextStyle(fontSize: 15, color: Color(0xFF828A89)),
              ),
              SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: profileItem.length,

                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5.0),
                      child: ListTile(
                        tileColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        leading: Icon(profileItem[index]['icon']),
                        title: Text(profileItem[index]['title']),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 100),
              ElevatedButton(

                style: ElevatedButton.styleFrom(
                  minimumSize: Size(340, 50),
                  backgroundColor: Colors.red,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_)=> Sign_In_Screen()));
                },
                child: Text(
                  "Log Out",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 17,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

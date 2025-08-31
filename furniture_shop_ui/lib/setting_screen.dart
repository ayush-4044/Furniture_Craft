import 'package:flutter/material.dart';

import 'main.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {

  final List<Map<String, dynamic>> SettingItem = [
    {'icon': Icons.notifications, 'title': "Notifications"},
    {'icon': Icons.email_outlined, 'title': "Email Settings"},
    {'icon': Icons.location_city_outlined, 'title': "Manage Addresses"},
    {'icon': Icons.wallet, 'title': "Manage payment"},
    {'icon': Icons.contact_support_rounded, 'title': "Data Control"},
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 50.0, left: 25),
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: Color(0xFFF0F0F2),
                    child: Icon(Icons.arrow_back),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 50.0, left: 90),
                child: Text(
                  "Setting",
                  style: TextStyle(color: Colors.black,fontSize: 20),
                ),
              ),
            ],
          ),
          SizedBox(height: 25,),
          Padding(
            padding: const EdgeInsets.only(left: 25, right: 25),
            child: ListView.builder(

              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: SettingItem.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: ListTile(
                      tileColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      leading: Icon(SettingItem[index]['icon']),
                      title: Text(SettingItem[index]["title"]),
                    ),
                  ),
                );
              },
            ),
          ),

        ],
      ),
    );
  }
}

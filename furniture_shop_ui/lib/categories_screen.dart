import 'package:flutter/material.dart';
import 'package:furniture_shop_ui/main.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final List<Map<String, dynamic>> catItem = [
    {
      'image': "images/grid1.png",
      'title': "Minimalist Chair",
      'subtitle': "126 products",
      'icon': Icons.arrow_forward_ios,
    },
    {
      'image': "images/grid2.png",
      'title': "Hiro Arm Chair",
      'subtitle': "236 products",
      'icon': Icons.arrow_forward_ios,
    },
    {
      'image': "images/grid3.png",
      'title': "Florence Chair",
      'subtitle': "375 products",
      'icon': Icons.arrow_forward_ios,
    },
    {
      'image': "images/grid4.png",
      'title': "Pearlystic Chair",
      'subtitle': "296 products",
      'icon': Icons.arrow_forward_ios,
    },
    {
      'image': "images/chair1.png",
      'title': "Arm Oxer Chair",
      'subtitle': "964 products",
      'icon': Icons.arrow_forward_ios,
    },
    {
      'image': "images/chair2.png",
      'title': "Ox Mathis Chair",
      'subtitle': "274 products",
      'icon': Icons.arrow_forward_ios,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          /// Header Row
          Padding(
            padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: const Color(0xFFF0F0F2),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const MainScreen()),
                      );
                    },
                  ),
                ),
                const Text(
                  "Categories",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: const Color(0xFFF0F0F2),
                  child: IconButton(
                    icon: const Icon(Icons.shopping_bag),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          /// Category List
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,

              itemCount: catItem.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0 ,vertical: 6.0),
                  child: Container(
                    height: 110,
                    width: 300,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,blurRadius: 7,
                          offset: Offset(0, 2)

                        )
                      ]

                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 20.0,
                          ),
                          child: Container(
                            height: 80,
                            width: 80,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: Color(0xFFF0F0F2),
                            ),
                            child: Center(
                              child: Image.asset(
                                catItem[index]['image'],
                                height: 60,
                              ),
                            ),
                          ),
                        ),Padding(
                          padding: const EdgeInsets.only(top: 20.0,left: 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text( catItem[index]['title'],style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17),),
                              SizedBox(height: 6,),
                              Text( catItem[index]['subtitle'],style: TextStyle(color: Color(0xFF828A89)),)
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 55.0),
                          child: Icon(catItem[index]['icon'],color:Color(0xFF828A89) ,),
                        )

                      ],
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

import 'package:flutter/material.dart';

class PopularScreen extends StatefulWidget {
  const PopularScreen({super.key});

  @override
  State<PopularScreen> createState() => _PopularScreenState();
}

class _PopularScreenState extends State<PopularScreen> {
  final List<Map<String, dynamic>> popItem = [
    {
      'image': "images/grid1.png",
      'title': "Levi Armchair",
      'subtitle': "Cultured White",
      'icon': Icons.shopping_bag,
      'price': '\$279.95',
    },
    {
      'image': "images/popular_chair1.png",
      'title': "Hiro Armchair",
      'subtitle': "Cultured White",
      'icon': Icons.shopping_bag,
      'price': '\$258.91',
    },
    {
      'image': "images/grid2.png",
      'title': "Slipcove Armchair",
      'subtitle': "Hatil-Loren",
      'icon': Icons.shopping_bag,
      'price': '\$369.86',
    },
    {
      'image': "images/popular_chair2.png",
      'title': "Rose Armchair",
      'subtitle': "Regal Furniture",
      'icon': Icons.shopping_bag,
      'price': '\$258.91',
    },
    {
      'image': "images/grid3.png",
      'title': "Besen Egge Chair",
      'subtitle': "Partex Furniture",
      'icon': Icons.shopping_bag,
      'price': '\$469.86',
    },
    {
      'image': "images/grid4.png",
      'title': "Slipcove Armchair",
      'subtitle':"Hatil-Loren",
      'icon': Icons.shopping_bag,
      'price': '\$265.86',
    },

  ];
  bool isFavorite = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 20.0, top: 50.0),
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
                  padding: const EdgeInsets.only(top: 50.0, left: 20.0),
                  child: Text(
                    "Popular",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(left: 20.0, top: 50.0, right: 20.0),
                  child: CircleAvatar(
                    radius: 25,
                    backgroundColor: Color(0xFFF0F0F2),
                    child: IconButton(
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : Colors.teal,
                        size: 25,
                      ),
                      onPressed: () {
                        setState(() {
                          isFavorite = !isFavorite;
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            ListView.builder(
              scrollDirection: Axis.vertical,
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: NeverScrollableScrollPhysics(),
              itemCount: popItem.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 6.0,
                ),
                child: Container(
                  height: 110,
                  width: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 5,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding : EdgeInsets.only(left: 20.0),
                        child: Container(
                          height: 80,
                          width: 80,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Color(0xFFF0F0F2),
                          ),
                          child: Center(
                            child:Image.asset(popItem[index]['image'],height: 60,),
                          ),
                        ),
                        
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 20.0,left: 10.0),
                        child: SizedBox(
                          width: 165,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(popItem[index]['title'],style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                              Text(popItem[index]['subtitle'],style: TextStyle(color: Color(0xFF828A89)),),
                              SizedBox(height: 8,),
                              Text(popItem[index]['price'],style: TextStyle(color: Color(0xFFF2A666)),),
                                  
                                  
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: CircleAvatar(
                          backgroundColor: Colors.teal,
                          child: Icon(popItem[index]['icon'],color: Colors.white,),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

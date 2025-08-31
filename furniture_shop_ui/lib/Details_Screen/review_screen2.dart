import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:furniture_shop_ui/Details_Screen/Detail_screen1.dart';

class ReviewScreen2 extends StatefulWidget {
  const ReviewScreen2({super.key});

  @override
  State<ReviewScreen2> createState() => _ReviewScreen2State();
}

class _ReviewScreen2State extends State<ReviewScreen2> {
  final List<Map<String, dynamic>> revItem = [
    {
      'avatar': 'images/user.jpg',
      'title': 'Angelina Anderson',
      'time': '16 Minutes ago',
      'subtitle':
          'nice studio, the app where You can buy Your furniture with just a top without any hassle_ products are realy awesome.....',
    },
    {
      'avatar': 'images/user.jpg',
      'title': 'Anila Erin Maha',
      'time': '16 Minutes ago',
      'subtitle':
          'Exellent place to discuss your  furniture ideas and get good suggetions and details.',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 50.0, left: 20, right: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);

                    },
                    child: CircleAvatar(
                      radius: 25,
                      backgroundColor: Color(0xFFF0F0F2),
                      child: Icon(Icons.arrow_back),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 90.0),
                    child: Text(
                      "Reviews",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 10.0,
                  ),
                  child: Column(
                    children: [
                      Text(
                        "4.6",
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      RatingBarIndicator(
                        rating: 4.5, // your rating value
                        itemBuilder: (context, index) =>
                            Icon(Icons.star, color: Colors.amber),
                        itemCount: 5,
                        itemSize: 20.0, // size of stars
                        direction: Axis.horizontal,
                      ),
                      SizedBox(height: 5),
                      Text(
                        "367 Reviews",
                        style: TextStyle(color: Color(0xFF828A89)),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 15),
                Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            "5 Stars",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 15),
                          Container(
                            height: 15,
                            width: 100,

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              color: Color(0xFFF0F0F2),
                            ),
                            child: Container(
                              margin: EdgeInsets.only(right: 14),
                              height: 15,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(3),
                                color: Colors.teal,
                              ),
                            ),
                          ),
                          SizedBox(width: 15),
                          Text(
                            "86%",
                            style: TextStyle(color: Color(0xFF828A89)),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Text(
                            "4 Stars",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 15),
                          Container(
                            height: 15,
                            width: 100,

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              color: Color(0xFFF0F0F2),
                            ),
                            child: Container(
                              margin: EdgeInsets.only(right: 84),
                              height: 15,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(3),
                                color: Colors.teal,
                              ),
                            ),
                          ),
                          SizedBox(width: 15),
                          Text(
                            "16%",
                            style: TextStyle(color: Color(0xFF828A89)),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Text(
                            "3 Stars",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 15),
                          Container(
                            height: 15,
                            width: 100,

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              color: Color(0xFFF0F0F2),
                            ),
                            child: Container(
                              margin: EdgeInsets.only(right: 88),
                              height: 15,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(3),
                                color: Colors.teal,
                              ),
                            ),
                          ),
                          SizedBox(width: 15),
                          Text(
                            "12%",
                            style: TextStyle(color: Color(0xFF828A89)),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Text(
                            "2 Stars",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 15),
                          Container(
                            height: 15,
                            width: 100,

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              color: Color(0xFFF0F0F2),
                            ),
                            child: Container(
                              margin: EdgeInsets.only(right: 92),
                              height: 15,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(3),
                                color: Colors.teal,
                              ),
                            ),
                          ),
                          SizedBox(width: 15),
                          Text(
                            "08%",
                            style: TextStyle(color: Color(0xFF828A89)),
                          ),
                        ],
                      ),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Text(
                            "1 Stars",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 17),
                          Container(
                            height: 15,
                            width: 100,

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(3),
                              color: Color(0xFFF0F0F2),
                            ),
                            child: Container(
                              margin: EdgeInsets.only(right: 96),
                              height: 15,

                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(3),
                                color: Colors.teal,
                              ),
                            ),
                          ),
                          SizedBox(width: 15),
                          Text(
                            "04%",
                            style: TextStyle(color: Color(0xFF828A89)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 20.0),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                minimumSize: Size(350, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(15),
                ),
              ),
              onPressed: () {},
              child: Text(
                "Write a Review",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 15),

            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: 25.0,
                vertical: 10.0,
              ),
              itemCount: revItem.length,
              itemBuilder: (context, index) {
                final reviews = revItem[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        backgroundImage: AssetImage(reviews['avatar']),
                        radius: 22,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  reviews['title'],
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    reviews['time'],
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            RatingBarIndicator(
                              rating: 4.5, // your rating value
                              itemBuilder: (context, index) =>
                                  Icon(Icons.star, color: Colors.amber),
                              itemCount: 5,
                              itemSize: 20.0, // size of stars
                              direction: Axis.horizontal,
                            ),
                            SizedBox(height: 4),
                            Text(
                              reviews['subtitle'],
                              style: TextStyle(fontSize: 15),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Read More',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.teal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            SizedBox(height: 90),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                constraints: BoxConstraints(minHeight: 60),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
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
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: TextField(
                          keyboardType: TextInputType.multiline,
                          minLines: 1,
                          maxLines: null,
                          decoration: const InputDecoration(
                            hintText: "Add a Comment",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15.0),
                      child: CircleAvatar(
                        radius: 23,
                        backgroundColor: Colors.teal,
                        child: const Icon(Icons.send, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}

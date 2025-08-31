import 'package:flutter/material.dart';
import 'package:furniture_shop_ui/payment_method_screen.dart';
import 'package:furniture_shop_ui/success_screen.dart';

import 'main.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int selectedAddress = -1;
  int selectedIndex = -1;
  final List<Map<String, dynamic>> addressItem = [
    {
      'id': 'Home Address',
      'address': 'Road Number 5649 Akali',
      'phone': '(269) 444-6853',
      'icon': Icons.edit,
    },
    {
      'id': 'Office Address',
      'address': '1578 H Blog Shekh Para',
      'phone': '259- 444-6853',
      'icon': Icons.edit,
    },
  ];
  final List<Map<String, dynamic>> paymentItem = [
    {'title': 'Credit Card', 'image': "images/credit_card.jpg"},
    {'title': 'Google Pay', 'image': "images/google_pay.jpg"},
    {'title': 'Apple Pay', 'image': "images/apple_pay.jpg"},
    {'title': 'All 12 Methods', 'image': "images/more_option.jpg"},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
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
                  padding: const EdgeInsets.only(top: 50.0, left: 90),
                  child: Text(
                    "Checkout",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                ),
              ],
            ),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Text(
                "Shipping To",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: addressItem.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    tileColor: Colors.white,
                    leading:
                    index ==
                        selectedAddress // or any condition based on your logic
                        ? Icon(
                      Icons.radio_button_checked,
                      color: Colors.teal,
                    )
                        : Icon(
                      Icons.radio_button_unchecked,
                      color: Colors.grey,
                    ),
                    onTap: () {
                      setState(() {
                        selectedAddress = index;
                      });
                    },
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          addressItem[index]['id'],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 3),
                        Text(
                          addressItem[index]['phone'],
                          style: TextStyle(
                            color: Color(0xFF828A89),
                            fontSize: 15,
                          ),
                        ),

                        Text(
                          addressItem[index]['address'],
                          style: TextStyle(
                            color: Color(0xFF828A89),
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    trailing: IconButton(
                      onPressed: () {},
                      icon: Icon(addressItem[index]['icon']),
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20.0, top: 15.0),
              child: Text(
                "Payment Method",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: paymentItem.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: ListTile(
                    tileColor: Colors.white,
                    leading: Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Color(0xFFF0F0F2),
                      ),
                      child: Center(
                        child: Image.asset(
                          paymentItem[index]['image'],
                          height: 28,
                        ),
                      ),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    title: Text(paymentItem[index]['title']),
                    trailing: paymentItem[index]['title'] == 'All 12 Methods'
                        ? Icon(Icons.arrow_forward_ios, color: Colors.black)
                        : index == selectedIndex
                        ? Icon(Icons.radio_button_checked, color: Colors.green)
                        : Icon(
                            Icons.radio_button_unchecked,
                            color: Colors.grey,
                          ),
                    onTap: () {
                      if (paymentItem[index]['title'] == 'All 12 Methods') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => PaymentMethodScreen()),
                        );
                      } else {
                        setState(() {
                          selectedIndex = index;
                        });
                      }
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
        ),
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Amount",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            summaryRow("Item total", "\$926.99",),
            summaryRow("Delivery Fee", "\$26.00"),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                Text("\$956.90",style: TextStyle(color: Color(0xFFF2A666),fontSize: 16),),
              ],
            ),

            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_)=>Successscreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text("Payment", style: TextStyle(fontSize: 18,color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
Widget summaryRow(String title , String value, {bool bold = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(color: Color(0xFF828A89),fontSize: 16, fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
        Text(value, style: TextStyle(color: Color(0xFFF2A666),
            fontSize: 16, fontWeight: bold ? FontWeight.bold : FontWeight.normal)),

      ],
    ),
  );
}
import 'package:flutter/material.dart';
import 'package:furniture_shop_ui/checkout_screen.dart';
import 'package:furniture_shop_ui/main.dart';

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(

        onWillPop: () async {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => MainScreen()),
      );
      return false;},
      child: Scaffold(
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
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>MainScreen()));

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
                      "Shopping",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 20.0, top: 50.0, right: 20.0),
                    child: CircleAvatar(
                      radius: 25,
                      backgroundColor: Color(0xFFF0F0F2),
                      child: IconButton(
                        icon: Icon(Icons.delete, color: Colors.red, size: 25),
                        onPressed: () {},
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(

                  decoration: BoxDecoration(

                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12.0,right: 5),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 15.0,bottom: 15.0,left: 10.0,right: 10.0),
                        child: Row(
                          children: [
                            Container(
                              height: 72,
                              width: 72,
                              decoration: BoxDecoration(

                                borderRadius: BorderRadius.circular(15),
                                color: Colors.grey[300],
                                image: DecorationImage(
                                  image: AssetImage("images/grid1.png"),
                                ),
                              ),
                            ),
                            SizedBox(width: 10,),
                            Container(
                              width: 145,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Rotating Lounge Chair",style: TextStyle(fontWeight: FontWeight.bold),),
                                  Text("Regal Do Lobo",style: TextStyle(  color: Color(0xFF828A89),),),
                                  SizedBox(height: 10,),
                                  Text(
                                    "\$279.95",
                                    style: TextStyle(
                                      color: Colors.orange,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 15,),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: Color(0xFFF0F0F2),
                                    child: Text(
                                      "-",
                                      style: TextStyle(color: Color(0xFF828A89)),
                                    ),
                                  ),
                                  Text("  01  "),
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: Colors.teal,
                                    child: Text(
                                      "+",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(

                  decoration: BoxDecoration(

                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12.0,right: 5),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 15.0,bottom: 15.0,left: 10.0,right: 10.0),
                        child: Row(
                          children: [
                            Container(
                              height: 72,
                              width: 72,
                              decoration: BoxDecoration(

                                borderRadius: BorderRadius.circular(15),
                                color: Colors.grey[300],
                                image: DecorationImage(
                                  image: AssetImage("images/grid2.png"),
                                ),
                              ),
                            ),
                            SizedBox(width: 10,),
                            Container(
                              width: 145,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Trapeziam Arm Chair",style: TextStyle(fontWeight: FontWeight.bold),),
                                  Text("Hatil-Loren",style: TextStyle(  color: Color(0xFF828A89),),),
                                  SizedBox(height: 10,),
                                  Text(
                                    "\$258.91",
                                    style: TextStyle(
                                      color: Colors.orange,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 15,),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: Color(0xFFF0F0F2),
                                    child: Text(
                                      "-",
                                      style: TextStyle(color: Color(0xFF828A89)),
                                    ),
                                  ),
                                  Text("  01  "),
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: Colors.teal,
                                    child: Text(
                                      "+",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(

                  decoration: BoxDecoration(

                    borderRadius: BorderRadius.circular(15),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 12.0,right: 5),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 15.0,bottom: 15.0,left: 10.0,right: 10.0),
                        child: Row(
                          children: [
                            Container(
                              height: 72,
                              width: 72,
                              decoration: BoxDecoration(

                                borderRadius: BorderRadius.circular(15),
                                color: Colors.grey[300],
                                image: DecorationImage(
                                  image: AssetImage("images/grid3.png"),
                                ),
                              ),
                            ),
                            SizedBox(width: 10,),
                            Container(
                              width: 145,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Corada D3 Lounge Chair",style: TextStyle(fontWeight: FontWeight.bold),),
                                  Text("Hatil-Loren",style: TextStyle(  color: Color(0xFF828A89),),),
                                  SizedBox(height: 10,),
                                  Text(
                                    "\$369.58",
                                    style: TextStyle(
                                      color: Colors.orange,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 15,),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: Color(0xFFF0F0F2),
                                    child: Text(
                                      "-",
                                      style: TextStyle(color: Color(0xFF828A89)),
                                    ),
                                  ),
                                  Text("  01  "),
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: Colors.teal,
                                    child: Text(
                                      "+",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 70,),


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
                "Order Summary",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              summaryRow("Subtotal", "\$926.99"),
              summaryRow("Shipping Cost", "\$26.00"),
              Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Total Payment",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                  Text("\$956.90",style: TextStyle(color: Color(0xFFF2A666),fontSize: 16),),
                ],
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_)=>CheckoutScreen()));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text("Check Out", style: TextStyle(fontSize: 18,color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


Widget summaryRow(String title, String value, {bool bold = false}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: TextStyle(color: Color(0xFF828A89),fontSize: 16, fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
        Text(value, style: TextStyle(color: Color(0xFFF2A666),fontSize: 16, fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
      ],
    ),
  );
}
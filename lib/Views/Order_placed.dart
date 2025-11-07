import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderPlacedScreenView extends StatelessWidget {
  const OrderPlacedScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Color(0xffEEF0F6),
        body: SingleChildScrollView(
          child: Column(
              children: [
                //Images Container
            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Container(
                width: 375,
                height: 198,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/images/bg-img.png"))),
                child: Padding(
                  padding: const EdgeInsets.only(top: 100),
                  child: Container(
                    child: Image.asset("assets/images/delivery-truck 1.png"),
                  ),
                ),
              ),
            ),
            //Text
            Padding(
              padding: const EdgeInsets.only(top: 70),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Your Order Has Been Placed',
                        style: GoogleFonts.inter(
                            color: Color(0xff121212),
                            fontWeight: FontWeight.w700,
                            letterSpacing: -1,
                            fontSize: 20),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Successfully',
                        style: GoogleFonts.inter(
                            color: Color(0xff121212),
                            fontWeight: FontWeight.w700,
                            letterSpacing: -1,
                            fontSize: 20),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Your order has been successfully placed and is on its way\nto being delivered. We appreciate your business and are ',
                        style: GoogleFonts.inter(
                            color: Color(0xff121212),
                            fontWeight: FontWeight.w500,
                            letterSpacing: -1,
                            fontSize: 12),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'excited to fulfill your purchase.',
                        style: GoogleFonts.inter(
                            color: Color(0xff121212),
                            fontWeight: FontWeight.w500,
                            letterSpacing: -1,
                            fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
                order_Container(),
                //bottom buttons
                order_BottomBtn(btnName1: "Home",btnName2: "View Orders",btnSize1: 12,btnSize2: 12,)
          ]),
        ));
  }
}

class order_BottomBtn extends StatelessWidget {
  final String btnName1;
  final String btnName2;
  final double btnSize1;
  final double btnSize2;
  const order_BottomBtn({
    required this.btnName1,
    required this.btnName2,
    required this.btnSize1,
    required this.btnSize2,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 210),
      child: Container(
        width: 375,
        height: 90,
        decoration: BoxDecoration(
            border: Border(top: BorderSide(color: Color(0xffD3D3D3))),
            color: Color(0xffFFFFFF)),
        child: Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //home button
            Padding(
              padding: const EdgeInsets.only(
                  top: 0, bottom: 0, left: 0, right: 8),
              child: Container(
                width: 140,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff121212),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  child: Text(btnName1,
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w500,
                          fontSize: btnSize1,
                          color: Color(0xffFFFFFF))),
                ),
              ),
            ),
            //View Orders button
            Padding(
              padding: const EdgeInsets.only(
                  top: 0, bottom: 0, left: 0, right: 0),
              child: Container(
                width: 140,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xffFF5934),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                  child: Text(btnName2,
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w500,
                          fontSize: btnSize2,
                          color: Color(0xffFFFFFF))),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class order_Container extends StatelessWidget {
  const order_Container({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24,right: 20,left: 20,bottom: 13),
      child: Container(
        width: 335,
        height: 350,
        decoration: BoxDecoration(
          color: Color(0xffFFFFFF),
          borderRadius: BorderRadius.circular(10)
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  Text(
                    'Order Details',
                    style: GoogleFonts.inter(
                        color: Color(0xff121212),
                        fontWeight: FontWeight.w600,
                        letterSpacing: -1,
                        fontSize: 18),
                  ),
                ],
              ),
            ),
            Divider(color: Color(0xffEEF0F6),),
            Padding(
              padding: const EdgeInsets.only(left: 10,top: 20),
              child: Row(
                children: [
                  Text(
                    'Order ID',
                    style: GoogleFonts.inter(
                        color: Color(0xff999999),
                        fontWeight: FontWeight.w500,
                        letterSpacing: -1,
                        fontSize: 12),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10,bottom: 16),
              child: Row(
                children: [
                  Text(
                    '#KR21241',
                    style: GoogleFonts.inter(
                        color: Color(0xff121212),
                        fontWeight: FontWeight.w600,
                        letterSpacing: -1,
                        fontSize: 12),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10,),
              child: Row(
                children: [
                  Text(
                    'Number of Items',
                    style: GoogleFonts.inter(
                        color: Color(0xff999999),
                        fontWeight: FontWeight.w500,
                        letterSpacing: -1,
                        fontSize: 12),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10,bottom: 16),
              child: Row(
                children: [
                  Text(
                    '3',
                    style: GoogleFonts.inter(
                        color: Color(0xff121212),
                        fontWeight: FontWeight.w600,
                        letterSpacing: -1,
                        fontSize: 12),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10,),
              child: Row(
                children: [
                  Text(
                    'Delivery Address',
                    style: GoogleFonts.inter(
                        color: Color(0xff999999),
                        fontWeight: FontWeight.w500,
                        letterSpacing: -1,
                        fontSize: 12),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10,bottom: 16),
              child: Row(
                children: [
                  Text(
                    'SD-21, North Nazimabad, Karachi',
                    style: GoogleFonts.inter(
                        color: Color(0xff121212),
                        fontWeight: FontWeight.w600,
                        letterSpacing: -1,
                        fontSize: 12),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10,),
              child: Row(
                children: [
                  Text(
                    'Expected Delivery',
                    style: GoogleFonts.inter(
                        color: Color(0xff999999),
                        fontWeight: FontWeight.w500,
                        letterSpacing: -1,
                        fontSize: 12),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10,bottom: 16),
              child: Row(
                children: [
                  Text(
                    'Monday, 14 April',
                    style: GoogleFonts.inter(
                        color: Color(0xff121212),
                        fontWeight: FontWeight.w600,
                        letterSpacing: -1,
                        fontSize: 12),
                  ),
                ],
              ),
            ),
            Divider(
              color: Color(0xffEEF0F6),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10,right: 10,top: 10),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total',
                    style: GoogleFonts.inter(
                        color: Color(0xff121212),
                        fontWeight: FontWeight.w500,
                        letterSpacing: -1,
                        fontSize: 14),
                  ),
                  Text(
                    '7400 Rs',
                    style: GoogleFonts.inter(
                        color: Color(0xffFF5934),
                        fontWeight: FontWeight.w500,
                        letterSpacing: -1,
                        fontSize: 14),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

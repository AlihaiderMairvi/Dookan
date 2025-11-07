import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReceiptViewScreen extends StatelessWidget {
  const ReceiptViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Color(0xffFF5934),
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Image.asset("assets/images/arrow_back_icon.png"),
          )),
      backgroundColor: Color(0xffFF5934),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 23, left: 20, right: 20),
              child: Container(
                width: 335,
                height: 576,
                decoration: BoxDecoration(color: Color(0xffFFFFFF)),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/dokanimg.png'),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 30),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Transaction Completed',
                            style: GoogleFonts.inter(
                                color: Color(0xff272727),
                                fontWeight: FontWeight.w700,
                                letterSpacing: -1,
                                fontSize: 24),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '11:13 03-09-2023',
                            style: GoogleFonts.inter(
                                color: Color(0xff2E2E2E),
                                fontWeight: FontWeight.w500,
                                letterSpacing: -1,
                                fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    //price container
                    Padding(
                      padding: const EdgeInsets.only(top: 22),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 160,
                            height: 51,
                            decoration: BoxDecoration(
                                color: Color(0xffEEF4EB),
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      left: 10, right: 10, top: 6, bottom: 6),
                                  child: Text(
                                    '32,400 Rs',
                                    style: GoogleFonts.inter(
                                        color: Color(0xffFF5934),
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: -1,
                                        fontSize: 28),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    //divider
                    Padding(
                      padding: const EdgeInsets.only(top: 20, bottom: 20),
                      child: Divider(
                        color: Color(0xffEEF0F6),
                      ),
                    ),
                    //details
                    Padding(
                      padding: const EdgeInsets.only(left: 24, right: 24),
                      child: Column(
                        children: [
                          //name details
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Paid by:',
                                style: GoogleFonts.inter(
                                    color: Color(0xff6C6C6C),
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: -1,
                                    fontSize: 13),
                              ),
                              Text(
                                'Muhammad Wajahat',
                                style: GoogleFonts.inter(
                                    color: Color(0xff000000),
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: -1,
                                    fontSize: 13),
                              ),
                            ],
                          ),
                          //items details
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Items:',
                                  style: GoogleFonts.inter(
                                      color: Color(0xff6C6C6C),
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: -1,
                                      fontSize: 13),
                                ),
                                RichText(
                                  text: TextSpan(
                                      text: "10 KG Wheat Bag ",
                                      style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                          color: Color(0xff333333)),
                                      children: [
                                        TextSpan(
                                          text: "x 10",
                                          style: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 13,
                                              color: Color(0xffFF7A5D)),
                                        ),
                                      ]),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                RichText(
                                  text: TextSpan(
                                      text: "10 KG Sugar Bag ",
                                      style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                          color: Color(0xff333333)),
                                      children: [
                                        TextSpan(
                                          text: "x 5",
                                          style: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 13,
                                              color: Color(0xffFF7A5D)),
                                        ),
                                      ]),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                RichText(
                                  text: TextSpan(
                                      text: "5 KG Rice Bag ",
                                      style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                          color: Color(0xff333333)),
                                      children: [
                                        TextSpan(
                                          text: "x 7",
                                          style: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 13,
                                              color: Color(0xffFF7A5D)),
                                        ),
                                      ]),
                                ),
                              ],
                            ),
                          ),
                          //item price
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Items Price:',
                                  style: GoogleFonts.inter(
                                      color: Color(0xff6C6C6C),
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: -1,
                                      fontSize: 13),
                                ),
                                Text(
                                  '32,300 Rs',
                                  style: GoogleFonts.inter(
                                      color: Color(0xff000000),
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -1,
                                      fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          //discount
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Discount:',
                                  style: GoogleFonts.inter(
                                      color: Color(0xff6C6C6C),
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: -1,
                                      fontSize: 13),
                                ),
                                Text(
                                  '-300 Rs',
                                  style: GoogleFonts.inter(
                                      color: Color(0xff000000),
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -1,
                                      fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                          //total bill
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Total Bill:',
                                  style: GoogleFonts.inter(
                                      color: Color(0xff6C6C6C),
                                      fontWeight: FontWeight.w500,
                                      letterSpacing: -1,
                                      fontSize: 13),
                                ),
                                Text(
                                  '-32,400 Rs',
                                  style: GoogleFonts.inter(
                                      color: Color(0xff000000),
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: -1,
                                      fontSize: 13),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    //divider
                    Padding(
                      padding: const EdgeInsets.only(top: 32, bottom: 32),
                      child: Divider(
                        color: Color(0xffEEF0F6),
                      ),
                    ),
                    //refrence
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Reference:',
                          style: GoogleFonts.inter(
                              color: Color(0xff3B3B3B),
                              fontWeight: FontWeight.w600,
                              letterSpacing: -1,
                              fontSize: 11),
                        ),
                        SizedBox(width: 5,),
                        Text(
                          '0x12414131255',
                          style: GoogleFonts.inter(
                              color: Color(0xff7E7E7E),
                              fontWeight: FontWeight.w600,
                              letterSpacing: -1,
                              fontSize: 11),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            //bottom buttons
            Padding(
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
                          child: Text("Share",
                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 15,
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
                          child: Text("Download",
                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: Color(0xffFFFFFF))),
                        ),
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

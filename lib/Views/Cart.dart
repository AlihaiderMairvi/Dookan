import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CartScreenView extends StatefulWidget {
  const CartScreenView({super.key});

  @override
  State<CartScreenView> createState() => _CartScreenViewState();
}

class _CartScreenViewState extends State<CartScreenView> {
  int count = 1;
  int count2 = 1;
  int count3 = 1;
  int count4 = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Cart",
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w700,
                          fontSize: 24,
                          color: Color(0xff121212)),
                    ),
                  ],
                ),
              ),
              //Divider
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Divider(
                  color: Color(0xffEEF0F6),
                ),
              ),
              //Containers of wheat
              //Container-1
              Padding(
                  padding: const EdgeInsets.only(top: 24, bottom: 10,left: 10,right: 10),
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height*0.13,
                    decoration: BoxDecoration(
                        color: Color(0xffEEF0F6),
                        borderRadius: BorderRadius.circular(10)),
                    child: Row(children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 23, bottom: 23, left: 8, right: 15),
                        child: Column(
                          children: [
                            Image.asset("assets/images/wheat-container.png")
                          ],
                        ),
                      ),
                      //details of wheat
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 17, bottom: 0, left: 0, right: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Wheat Grain Bag",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                      color: Color(0xff121212)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "x 10 Kg",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                      color: Color(0xffADADAF)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "1200 Rs",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      color: Color(0xffFF5934)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 6),
                                  child: Text(
                                    "1600 Rs",
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                        color: Color(0xff000000)),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      //counter
                      Column(
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 26, bottom: 36, left: 24, right: 8),
                                child: Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                        color: Color(0xffFFFFFF),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            if (count > 1) count--;
                                          });
                                        },
                                        icon: Image.asset(
                                            "assets/images/minus.png"))),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 26, bottom: 36),
                                child: Text(
                                  '$count',
                                  style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff000000)),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 26, bottom: 36, left: 8, right: 5),
                                child: Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                        color: Color(0xff121212),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            count++;
                                          });
                                        },
                                        icon: Image.asset(
                                            "assets/images/add.png"))),
                              ),
                            ],
                          )
                        ],
                      ),
                    ]),
                  )),
              //Container-2
              Padding(
                  padding: const EdgeInsets.only(
                    bottom: 10,
                    left: 10,right: 10
                  ),
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height*0.13,
                    decoration: BoxDecoration(
                        color: Color(0xffEEF0F6),
                        borderRadius: BorderRadius.circular(10)),
                    child: Row(children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 23, bottom: 23, left: 8, right: 15),
                        child: Column(
                          children: [
                            Image.asset("assets/images/wheat-container.png")
                          ],
                        ),
                      ),
                      //details of wheat
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 17, bottom: 0, left: 0, right: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Wheat Grain Bag",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                      color: Color(0xff121212)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "x 10 Kg",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                      color: Color(0xffADADAF)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "1200 Rs",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      color: Color(0xffFF5934)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 6),
                                  child: Text(
                                    "1600 Rs",
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                        color: Color(0xff000000)),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      //counter
                      Column(
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 26, bottom: 36, left: 24, right: 8),
                                child: Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                        color: Color(0xffFFFFFF),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            if (count2 > 1) count2--;
                                          });
                                        },
                                        icon: Image.asset(
                                            "assets/images/minus.png"))),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 26, bottom: 36),
                                child: Text(
                                  '$count2',
                                  style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff000000)),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 26, bottom: 36, left: 8, right: 5),
                                child: Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                        color: Color(0xff121212),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            count2++;
                                          });
                                        },
                                        icon: Image.asset(
                                            "assets/images/add.png"))),
                              ),
                            ],
                          )
                        ],
                      ),
                    ]),
                  )),
              //Container-3
              Padding(
                  padding: const EdgeInsets.only(bottom: 10,left: 10,right: 10),
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height*0.13,
                    decoration: BoxDecoration(
                        color: Color(0xffEEF0F6),
                        borderRadius: BorderRadius.circular(10)),
                    child: Row(children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 23, bottom: 23, left: 8, right: 15),
                        child: Column(
                          children: [
                            Image.asset("assets/images/wheat-container.png")
                          ],
                        ),
                      ),
                      //details of wheat
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 17, bottom: 0, left: 0, right: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Wheat Grain Bag",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                      color: Color(0xff121212)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "x 10 Kg",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                      color: Color(0xffADADAF)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "1200 Rs",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      color: Color(0xffFF5934)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 6),
                                  child: Text(
                                    "1600 Rs",
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                        color: Color(0xff000000)),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      //counter
                      Column(
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 26, bottom: 36, left: 24, right: 8),
                                child: Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                        color: Color(0xffFFFFFF),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            if (count3 > 1) count3--;
                                          });
                                        },
                                        icon: Image.asset(
                                            "assets/images/minus.png"))),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 26, bottom: 36),
                                child: Text(
                                  '$count3',
                                  style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff000000)),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 26, bottom: 36, left: 8, right: 5),
                                child: Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                        color: Color(0xff121212),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            count3++;
                                          });
                                        },
                                        icon: Image.asset(
                                            "assets/images/add.png"))),
                              ),
                            ],
                          )
                        ],
                      ),
                    ]),
                  )),
              //Container-4
              Padding(
                  padding: const EdgeInsets.only(bottom: 10,left: 10,right: 10),
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height*0.13,
                    decoration: BoxDecoration(
                        color: Color(0xffEEF0F6),
                        borderRadius: BorderRadius.circular(10)),
                    child: Row(children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 23, bottom: 23, left: 8, right: 15),
                        child: Column(
                          children: [
                            Image.asset("assets/images/wheat-container.png")
                          ],
                        ),
                      ),
                      //details of wheat
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 17, bottom: 0, left: 0, right: 15),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Wheat Grain Bag",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 15,
                                      color: Color(0xff121212)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "x 10 Kg",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                      color: Color(0xffADADAF)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "1200 Rs",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      color: Color(0xffFF5934)),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 6),
                                  child: Text(
                                    "1600 Rs",
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                        color: Color(0xff000000)),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      //counter
                      Column(
                        children: [
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 26, bottom: 36, left: 24, right: 8),
                                child: Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                        color: Color(0xffFFFFFF),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            if (count4 > 1) count4--;
                                          });
                                        },
                                        icon: Image.asset(
                                            "assets/images/minus.png"))),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(top: 26, bottom: 36),
                                child: Text(
                                  '$count4',
                                  style: GoogleFonts.inter(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xff000000)),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 26, bottom: 36, left: 8, right: 5),
                                child: Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                        color: Color(0xff121212),
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: IconButton(
                                        onPressed: () {
                                          setState(() {
                                            count4++;
                                          });
                                        },
                                        icon: Image.asset(
                                            "assets/images/add.png"))),
                              ),
                            ],
                          )
                        ],
                      ),
                    ]),
                  )),
              //bottom container
              Padding(
                padding: const EdgeInsets.only(top: 210),
                child: Container(
                  width: 375,
                  height: 90,
                  decoration: BoxDecoration(
                      border: Border(top: BorderSide(color: Color(0xffD3D3D3))),
                      color: Color(0xffFFFFFF)),
                  //counter
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 24,top: 20),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  "Total",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                      color: Color(0xff999999)),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  "7200 Rs",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                      color: Color(0xffFF5934)),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      //Add to Cart button
                      Padding(
                        padding: const EdgeInsets.only(
                            top: 17, bottom: 26, left: 150, right: 8),
                        child: Container(
                          width: 100,
                          height: 45,
                          child: ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xff121212),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                            ),
                            child: Text("Buy Now",
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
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
      ),
    );
  }
}

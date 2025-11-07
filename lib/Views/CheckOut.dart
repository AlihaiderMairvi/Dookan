import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckoutScreenView extends StatelessWidget {
  const CheckoutScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Image.asset("assets/images/arrow_back_icon.png"),
      )),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                  left: 20, top: 23, bottom: 28, right: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: Text(
                      'Checkout',
                      style: GoogleFonts.inter(
                          color: Color(0xff272727),
                          fontWeight: FontWeight.w700,
                          letterSpacing: -1,
                          fontSize: 24),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Icon(
                      Icons.more_vert_outlined,
                    ),
                  )
                ],
              ),
            ),
            Divider(
              color: Color(0xffEEF0F6),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Delivery Address',
                    style: GoogleFonts.inter(
                        color: Color(0xff272727),
                        fontWeight: FontWeight.w600,
                        letterSpacing: -1,
                        fontSize: 18),
                  ),
                ],
              ),
            ),
            Padding(
                padding: const EdgeInsets.only(top: 24, bottom: 10),
                child: Container(
                  width: 335,
                  height: 92,
                  decoration: BoxDecoration(
                      color: Color(0xffEEF0F6),
                      borderRadius: BorderRadius.circular(10)),
                  child: Row(children: [
                    //customer details
                    Padding(
                      padding: const EdgeInsets.only(left: 8,top: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "SD-21, North Nazimabad, Karachi",
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 15,
                                    color: Color(0xff121212)),
                              ),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 3,bottom: 3),
                            child: Row(
                              children: [
                                Text(
                                  "Muhammad Wajahat",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 13,
                                      color: Color(0xffADADAF)),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text(
                                "+92321-6646491",
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                    color: Color(0xffADADAF)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ]),
                )),
            //Items
            Padding(
              padding: const EdgeInsets.only(left: 20,top: 16,),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Items',
                    style: GoogleFonts.inter(
                        color: Color(0xff272727),
                        fontWeight: FontWeight.w600,
                        letterSpacing: -1,
                        fontSize: 18),
                  ),
                ],
              ),
            ),
            //Containers
            //container-01
            Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 10),
                child: Container(
                  width: 335,
                  height: 92,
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
                    //quantity
                    Padding(
                      padding: const EdgeInsets.only(top: 30,left: 50),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Quantity",
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                    color: Color(0xffB2B4B9)),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "03",
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                    color: Color(0xff000000)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  ]),
                )),
            //container-02
            Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  width: 335,
                  height: 92,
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
                    //quantity
                    Padding(
                      padding: const EdgeInsets.only(top: 30,left: 50),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Quantity",
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                    color: Color(0xffB2B4B9)),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "03",
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                    color: Color(0xff000000)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  ]),
                )),
            //container-03
            Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  width: 335,
                  height: 92,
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
                    //quantity
                    Padding(
                      padding: const EdgeInsets.only(top: 30,left: 50),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Quantity",
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                    color: Color(0xffB2B4B9)),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                "03",
                                style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                    color: Color(0xff000000)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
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
                                "7400 Rs",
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
                          top: 17, bottom: 26, left: 130, right: 8),
                      child: Container(
                        width: 120,
                        height: 100,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xff121212),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                          child: Text("Place Order",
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
            )
          ],
        ),
      ),
    );
  }
}

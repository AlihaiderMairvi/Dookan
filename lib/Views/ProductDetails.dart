import 'package:dokanapp/Views/Login_screen.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductdetailsScreenView extends StatefulWidget {
  const ProductdetailsScreenView({super.key});

  @override
  State<ProductdetailsScreenView> createState() =>
      _ProductdetailsScreenViewState();
}

class _ProductdetailsScreenViewState extends State<ProductdetailsScreenView> {
  int count = 01;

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
            Container(
              width: 375,
              height: 198,
              decoration: BoxDecoration(
                  color: Color(0xffEEF0F6),
                  image: DecorationImage(
                      image: AssetImage("assets/images/card-weat.png"))),
            ),
            //Wheat Grain Bag
            Padding(
              padding: const EdgeInsets.only(left: 20, top: 24, bottom: 14),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Wheat Grain Bag",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w700,
                            fontSize: 20,
                            color: Color(0xff121212)),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Wheat",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Color(0xffADADAF)),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "1200 Rs",
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Color(0xffFF5934)),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Text(
                          "1600 Rs",
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Color(0xff000000)),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: Row(
                      children: [
                        Text(
                          "Description",
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontSize: 18,
                              color: Color(0xff000000)),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 14,
                    ),
                    child: Row(
                      children: [
                        RichText(
                          text: TextSpan(
                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 11,
                                  color: Color(0xffADADAF)),
                              children: [
                                TextSpan(
                                  text:
                                      "Sed pellentesque ac nisl ipsum ipsum. Nunc ac malesuada\nmassa faucibus quis. In etiam velit amet mi lorem proin\nduis ullamcorper et. Enim neque at... ",
                                ),
                                TextSpan(
                                    text: "Read More",
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 11,
                                        color: Color(0xff121212)),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    LoginScreenView()));
                                      }),
                              ]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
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
                      padding: const EdgeInsets.only(
                          top: 26, bottom: 36, left: 24, right: 8),
                      child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                              color: Color(0xffEEF0F6),
                              borderRadius: BorderRadius.circular(10)),
                          child: IconButton(
                              onPressed: () {
                                setState(() {
                                  if(count>1) count--;
                                });
                              },
                              icon: Image.asset("assets/images/minus.png"))),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 26,bottom: 36),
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
                              borderRadius: BorderRadius.circular(10)),
                          child: IconButton(
                              onPressed: () {
                                setState(() {
                                  count++;
                                });
                              },
                              icon: Image.asset("assets/images/add.png"))),
                    ),
                    //Add to Cart button
                    Padding(
                      padding: const EdgeInsets.only(
                          top: 14, bottom: 26, left: 110, right: 8),
                      child: Container(
                        width: 125,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xff121212),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                          child: Text("Add to Cart",
                              style: GoogleFonts.inter(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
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

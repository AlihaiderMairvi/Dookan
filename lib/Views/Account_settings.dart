import 'package:dokanapp/Views/Order_placed.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class AccountSettingsView extends StatelessWidget {
  const AccountSettingsView({super.key});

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
              padding: const EdgeInsets.only(left: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Text(
                        'Account Settings',
                        style: GoogleFonts.inter(
                            color: Color(0xff272727),
                            fontWeight: FontWeight.w700,
                            letterSpacing: -1,
                            fontSize: 24),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'Please provide following details below',
                        style: GoogleFonts.inter(
                            color: Color(0xff949494),
                            fontWeight: FontWeight.w400,
                            letterSpacing: -1,
                            fontSize: 15),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            //text fields
            Padding(
              padding: const EdgeInsets.only(top: 30, bottom: 0),
              child: Container(
                width: 342,
                height: 56,
                decoration: BoxDecoration(
                    color: Color(0xffEEF0F6),
                    borderRadius: BorderRadius.circular(4)),
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: TextFormField(
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Muhammad Wajahat",
                              hintStyle: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff121212))),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 0),
              child: Container(
                width: 342,
                height: 56,
                decoration: BoxDecoration(
                    color: Color(0xffEEF0F6),
                    borderRadius: BorderRadius.circular(4)),
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: TextFormField(
                          decoration: InputDecoration(
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(
                                    "assets/images/flag.png"),
                              ),
                              border: InputBorder.none,
                              hintText: "+92 3140090925",
                              hintStyle: GoogleFonts.inter(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: Color(0xff121212))),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 0),
              child: Container(
                width: 342,
                height: 56,
                decoration: BoxDecoration(
                    color: Color(0xffEEF0F6),
                    borderRadius: BorderRadius.circular(4)),
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: TextFormField(
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Karwaan General Store",
                              hintStyle: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff121212))),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 0),
              child: Container(
                width: 342,
                height: 56,
                decoration: BoxDecoration(
                    color: Color(0xffEEF0F6),
                    borderRadius: BorderRadius.circular(4)),
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: TextFormField(
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "SD-21, North Nazimabad, Karachi",
                              hintStyle: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff121212))),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 0),
              child: Container(
                width: 342,
                height: 56,
                decoration: BoxDecoration(
                    color: Color(0xffEEF0F6),
                    borderRadius: BorderRadius.circular(4)),
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12),
                        child: TextFormField(
                          decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Parchoon",
                              hintStyle: GoogleFonts.inter(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xff121212)),
                              suffixIcon: Image.asset("assets/images/arrow_drop_down.png")
                          ),
                        ),
                      ),
                    )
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


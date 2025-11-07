import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NodatafoundScreenView extends StatelessWidget {
  const NodatafoundScreenView({super.key});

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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 210),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/images/cloud 1.png"),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'No Data Found',
                  style: GoogleFonts.inter(
                      color: Color(0xff272727),
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1,
                      fontSize: 24),
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Please add or import data first',
                style: GoogleFonts.inter(
                    color: Color(0xff272727),
                    fontWeight: FontWeight.w400,
                    letterSpacing: -1,
                    fontSize: 18),
              ),
            ],
          )
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class NotificationsScreenView extends StatelessWidget {
  const NotificationsScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Image.asset("assets/images/arrow_back_icon.png"),
          ),
        title: Text(
          'Notifications',
          style: GoogleFonts.inter(
              color: Color(0xff272727),
              fontWeight: FontWeight.w700,
              letterSpacing: -1,
              fontSize: 24),
        ),
        titleSpacing: -10,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20,bottom: 15),
              child: Divider(
                color: Color(0xffEEF0F6),
              ),
            ),
            //conatiner-1
            Flash_conatiner(),
            //conatiner-2
            Flash_conatiner(),
            //conatiner-3
            Flash_conatiner(),
            //conatiner-4
            Flash_conatiner(),
            //conatiner-5
            Flash_conatiner(),
            //conatiner-6
            Flash_conatiner(),
            //conatiner-7
            Flash_conatiner(),
          ],
        ),
      ),
    );
  }
}

class Flash_conatiner extends StatelessWidget {
  const Flash_conatiner({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20,right:20,top: 15),
      child: Container(
        width: 335,
        height: 79,
        decoration: BoxDecoration(
          color: Color(0xffEEF0F6),
          borderRadius: BorderRadius.circular(10)
        ),
        child: Row(
          children: [
            //logo
            Padding(
              padding: const EdgeInsets.only(top: 12,left: 8,bottom: 29,right: 17),
              child: Column(
                children: [
                  Image.asset("assets/images/discount 1.png")
                ],
              ),
            ),
            //text
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Flash Sale Alert!',
                        style: GoogleFonts.inter(
                            color: Color(0xff121212),
                            fontWeight: FontWeight.w500,
                            letterSpacing: -1,
                            fontSize: 15),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        'Flash Sale Alert!Dont miss out on our one-day only flash sale!\nGet 20% off all Products. ',
                        style: GoogleFonts.inter(
                            color: Color(0xff8E8F93),
                            fontWeight: FontWeight.w500,
                            letterSpacing: -1,
                            fontSize: 9),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            //day
            Padding(
              padding: const EdgeInsets.only(top: 12,left: 10),
              child: Column(
                children: [
                  Text(
                    '1 Day Ago',
                    style: GoogleFonts.inter(
                        color: Color(0xff8E8F93),
                        fontWeight: FontWeight.w500,
                        letterSpacing: -1,
                        fontSize: 9),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

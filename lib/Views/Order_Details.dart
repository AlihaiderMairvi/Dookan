import 'package:dokanapp/Models/OrderListingModel.dart';
import 'package:dokanapp/Views/Order_placed.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderDetailsScreenView extends StatelessWidget {
  final Order order;

  const OrderDetailsScreenView({Key? key, required this.order})
      : super(key: key);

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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    left: 20, top: 23, bottom: 0, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: Text(
                        'Order Details',
                        style: GoogleFonts.inter(
                            color: Color(0xff272727),
                            fontWeight: FontWeight.w700,
                            letterSpacing: -1,
                            fontSize: 24),
                      ),
                    ),
                    Image.asset("assets/images/whatapp-logo.png"),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                    top: 24, right: 20, left: 20, bottom: 13),
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height*0.5,
                  decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      borderRadius: BorderRadius.circular(10)),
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
                      Divider(
                        color: Color(0xffEEF0F6),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10, top: 20),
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
                        padding: const EdgeInsets.only(left: 10, bottom: 16),
                        child: Row(
                          children: [
                            Text(
                              "${order.orderNumber ?? order.id}",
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
                        padding: const EdgeInsets.only(
                          left: 10,
                        ),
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
                        padding: const EdgeInsets.only(left: 10, bottom: 16),
                        child: Row(
                          children: [
                            Text(
                              "${order.orderItems?.length ?? 0}",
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
                        padding: const EdgeInsets.only(
                          left: 10,
                        ),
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
                        padding: const EdgeInsets.only(left: 10, bottom: 16),
                        child: Row(
                          children: [
                            Text(
                              "${order.shippingAddress?.address ?? "N/A"}",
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
                        padding: const EdgeInsets.only(
                          left: 10,
                        ),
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
                        padding: const EdgeInsets.only(left: 10, bottom: 16),
                        child: Row(
                          children: [
                            Text(
                              "${order.deliveryDate != null ? "${order.deliveryDate!.day}-${order.deliveryDate!.month}-${order.deliveryDate!.year}" : "N/A"}",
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
                        padding:
                            const EdgeInsets.only(left: 10, right: 10, top: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              "${order.totalAmount ?? 0} Rs",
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
              ),
              //api data
              // Column(
              //   crossAxisAlignment: CrossAxisAlignment.start,
              //   children: [
              //     Text("Order ID: ${order.orderNumber ?? order.id}"),
              //     SizedBox(height: 8),
              //     Text("Items: ${order.orderItems?.length ?? 0}"),
              //     SizedBox(height: 8),
              //     Text("Address: ${order.shippingAddress?.address ?? "N/A"}"),
              //     SizedBox(height: 8),
              //     Text("Expected Delivery: ${order.deliveryDate != null
              //         ? "${order.deliveryDate!.day}-${order.deliveryDate!.month}-${order.deliveryDate!.year}"
              //         : "N/A"}"),
              //     SizedBox(height: 8),
              //     Text("Total: ${order.totalAmount ?? 0} Rs"),
              //   ],
              // ),
              order_BottomBtn(
                btnName1: "Download Invoice",
                btnName2: "Cancel Order",
                btnSize1: 10,
                btnSize2: 11,
              )
            ],
          ),
        ),
      ),
    );
  }
}

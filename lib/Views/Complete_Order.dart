import 'package:dokanapp/Provider/token.dart';
import 'package:dokanapp/Services/order.dart';
import 'package:dokanapp/Views/Order_Details.dart';
import 'package:dokanapp/Views/Orderscreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../Models/OrderListingModel.dart';

class CompleteOrdersScreenView extends StatelessWidget {
  final String status;

  const CompleteOrdersScreenView({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    var tokenProvider = Provider.of<TokenProvider>(context);

    return FutureBuilder<OrderListingModel>(
      future: OrderServices().getAllOrders(tokenProvider.getToken()),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data!.orders!.isEmpty) {
          return const Center(child: Text("No orders found"));
        }

        // Filter orders by status (if API provides status field)
        final orders = snapshot.data!.orders!
            .where((order) => (order.status ?? "").toLowerCase() == status)
            .toList();

        if (orders.isEmpty) {
          return Center(child: Text("No $status orders"));
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 16),
          itemCount: orders.length,
          itemBuilder: (context, index) {
            final order = orders[index];
            return CompletedContainer(
              order: order,
              idname: "ID # ${order.orderNumber ?? order.id}",
              itemsNum: "${order.orderItems?.length ?? 0} items",
              price: "${order.totalAmount ?? 0} Rs",
              address: order.shippingAddress?.address ?? "No address",
              date: order.deliveryDate != null
                  ? "${order.deliveryDate!.day}-${order.deliveryDate!.month}-${order.deliveryDate!.year}"
                  : "N/A",
            );
          },
        );
      },
    );
  }
}

class CompletedContainer extends StatelessWidget {
  final Order order;

  const CompletedContainer({
    super.key,
    required this.order,
    required this.idname,
    required this.itemsNum,
    required this.address,
    required this.price,
    required this.date,
  });

  final String idname;
  final String itemsNum;
  final String address;
  final String price;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => OrderDetailsScreenView(order: order)));
        },
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height*0.24,
          decoration: BoxDecoration(
              color: Color(0xffEEF0F6),
              borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.only(left: 12, top: 15, bottom: 8),
            child: Column(
              children: [
                Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          idname,
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Color(0xff121212)),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          itemsNum,
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                              color: Color(0xffB2B4B9)),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          address,
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 12,
                              color: Color(0xffB2B4B9)),
                        )
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 15),
                          child: Container(
                            width: 70,
                            height: 30,
                            decoration: BoxDecoration(
                                color: Color(0xffD2E8E1),
                                borderRadius: BorderRadius.circular(10)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Completed",
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 10,
                                      color: Color(0xff17B556)),
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    Row(
                      children: [
                        //amount/price
                        Padding(
                          padding: const EdgeInsets.only(top: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "Amount",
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
                                    price,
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
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 20, right: 20, top: 10),
                          child:
                              Image.asset("assets/images/Divider-straight.png"),
                        ),
                        //date
                        Padding(
                          padding: const EdgeInsets.only(left: 0, top: 10),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Text(
                                    "Expected Delivery",
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                        color: Color(0xffB2B4B9)),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  Text(
                                    date,
                                    style: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        color: Color(0xff121212)),
                                  )
                                ],
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:dokanapp/Models/OrderListingModel.dart';
import 'package:dokanapp/Provider/token.dart';
import 'package:dokanapp/Services/order.dart';
import 'package:dokanapp/Views/CancelOrder.dart';
import 'package:dokanapp/Views/Complete_Order.dart';
import 'package:dokanapp/Views/Order_Details.dart';
import 'package:dokanapp/Views/ProcessingOrder.dart';
import 'package:dokanapp/Views/ReturedOrder.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OrderScreenView extends StatelessWidget {
  const OrderScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: Text(
            'Orders',
            style: GoogleFonts.inter(
              color: const Color(0xff272727),
              fontWeight: FontWeight.w700,
              letterSpacing: -1,
              fontSize: 24,
            ),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          child: Column(
            children: [
              const Divider(color: Color(0xffEEF0F6)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xffF7F8FA),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TabBar(
                    isScrollable: true,
                    labelColor: Colors.red,
                    unselectedLabelColor: Colors.black,
                    indicator: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    indicatorPadding:
                        const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                    labelStyle: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                    tabs: const [
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        child: Tab(text: 'Pending'),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        child: Tab(text: 'Completed'),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        child: Tab(text: 'Cancelled'),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        child: Tab(text: 'Processed'),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        child: Tab(text: 'Returned'),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: TabBarView(
                  physics: const BouncingScrollPhysics(),
                  children: const [
                    OrdersListTab(status: "pending"),
                    CompleteOrdersScreenView(status: "cancelled"),
                    CancelOrdersScreenView(status: "cancelled"),
                    ProcessingOrdersScreenView(status: "processing"),
                    ReturnedOrdersScreenView(status: "processing"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OrdersListTab extends StatelessWidget {
  final String status;

  const OrdersListTab({super.key, required this.status});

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
            return PendingContainer(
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

class PendingContainer extends StatelessWidget {
  final Order order;

  const PendingContainer({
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
              color: const Color(0xffEEF0F6),
              borderRadius: BorderRadius.circular(10)),
          child: Padding(
            padding: const EdgeInsets.only(left: 12, top: 15, bottom: 8),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      idname,
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: const Color(0xff121212)),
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
                          color: const Color(0xffB2B4B9)),
                    )
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        address,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontSize: 12,
                            color: const Color(0xffB2B4B9)),
                      ),
                    )
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Container(
                        width: 70,
                        height: 30,
                        decoration: BoxDecoration(
                            color: const Color(0xffD9DAE0),
                            borderRadius: BorderRadius.circular(10)),
                        child: Center(
                          child: Text(
                            "Pending",
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 10,
                                color: const Color(0xff121212)),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                Row(
                  children: [
                    // Amount
                    Padding(
                      padding: const EdgeInsets.only(top: 15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Amount",
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                                color: const Color(0xffB2B4B9)),
                          ),
                          Text(
                            price,
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                                color: const Color(0xffFF5934)),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 20, right: 20, top: 10),
                      child: Image.asset("assets/images/Divider-straight.png"),
                    ),
                    // Date
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Column(
                        children: [
                          Text(
                            "Expected Delivery",
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 12,
                                color: const Color(0xffB2B4B9)),
                          ),
                          Text(
                            date,
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                color: const Color(0xff121212)),
                          ),
                        ],
                      ),
                    )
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

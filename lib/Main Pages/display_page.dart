
import 'package:flutter/material.dart';
import 'package:todo/Main%20Pages/add_expense_page.dart';

import 'Home_page.dart';

class MainPage extends StatelessWidget {
  MainPage({super.key});

  final List<Map<String, dynamic>> expenses = [
    {'icon': Icons.wifi, 'name': 'Wi-Fi', 'title': 'Wi-Fi Recharge', 'category': 'Wi-Fi'},
    {'icon': Icons.water_drop, 'name': 'Water', 'title': 'Water Bill', 'category': 'Water'},
    {'icon': Icons.bolt, 'name': 'Electricity', 'title': 'Electricity Bill', 'category': 'Electricity'},
    {'icon': Icons.shopping_cart, 'name': 'Grocery', 'title': 'Monthly Grocery', 'category': 'Grocery'},
    {'icon': Icons.tv, 'name': 'TV Recharge', 'title': 'TV Recharge', 'category': 'TV Recharge'},
    {'icon': Icons.local_drink, 'name': 'Milk Man', 'title': 'Milk', 'category': 'Milk Man'},
    {'icon': Icons.grain, 'name': 'Grains', 'title': 'Grains', 'category': 'Grains'},
    {'icon': Icons.local_fire_department, 'name': 'Gas Cylinder', 'title': 'Gas Cylinder', 'category': 'Gas Cylinder'},
    {'icon': Icons.phone_android, 'name': 'Mobile', 'title': 'Mobile Recharge', 'category': 'Mobile'},
    {'icon': Icons.cleaning_services, 'name': 'Cleaning', 'title': 'Cleaning Items', 'category': 'Cleaning'},
    {'icon': Icons.eco, 'name': 'Vegetables', 'title': 'Vegetables', 'category': 'Vegetables'},
    {'icon': Icons.medical_services, 'name': 'Medicines', 'title': 'Medicines', 'category': 'Medicines'},
    {'icon': Icons.language, 'name': 'Internet', 'title': 'Internet Bill', 'category': 'Internet'},
    {'icon': Icons.apple, 'name': 'Fruits', 'title': 'Fruits', 'category': 'Fruits'},
    {'icon': Icons.fastfood, 'name': 'Snacks', 'title': 'Snacks', 'category': 'Snacks'},
    {'icon': Icons.home_repair_service, 'name': 'Maintenance', 'title': 'House Maintenance', 'category': 'Maintenance'},
    {'icon': Icons.newspaper, 'name': 'Newspaper', 'title': 'Newspaper', 'category': 'Newspaper'},
    {'icon': Icons.local_laundry_service, 'name': 'Laundry', 'title': 'Laundry', 'category': 'Laundry'},
    {'icon': Icons.local_parking, 'name': 'Parking', 'title': 'Parking', 'category': 'Parking'},
    {'icon': Icons.local_gas_station, 'name': 'Petrol', 'title': 'Petrol', 'category': 'Petrol'},
    {'icon': Icons.directions_bus, 'name': 'Transport', 'title': 'Transport', 'category': 'Transport'},
    {'icon': Icons.school, 'name': 'School Fees', 'title': 'School Fees', 'category': 'School Fees'},
    {'icon': Icons.menu_book, 'name': 'Tuition', 'title': 'Tuition Fees', 'category': 'Tuition'},
    {'icon': Icons.person, 'name': 'Personal Care', 'title': 'Personal Care', 'category': 'Personal Care'},
    {'icon': Icons.handyman, 'name': 'Home Repair', 'title': 'Home Repair', 'category': 'Home Repair'},
    {'icon': Icons.restaurant, 'name': 'Eating Out', 'title': 'Eating Outside', 'category': 'Eating Out'},
    {'icon': Icons.shopping_bag, 'name': 'Shopping', 'title': 'Online Shopping', 'category': 'Shopping'},
    {'icon': Icons.more_horiz, 'name': 'Other', 'title': 'Other Expenses', 'category': 'Other'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3FA),

      appBar: AppBar(
        backgroundColor: const Color(0xffF3F3FA),
        elevation: 0,
        title: const Text(
          'Home Expense',
          style: TextStyle(
            color: Color(0xff29245B),
            fontWeight: FontWeight.bold,
            fontSize: 23,
          ),
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          double width = constraints.maxWidth;

          int crossAxisCount;

          if (width < 360) {
            crossAxisCount = 3;
          } else if (width < 600) {
            crossAxisCount = 4;
          } else if (width < 900) {
            crossAxisCount = 5;
          } else {
            crossAxisCount = 6;
          }

          double pagePadding = width < 400 ? 12 : 20;

          double iconBoxSize = width < 400
              ? 42
              : width < 600
              ? 48
              : width < 900
              ? 55
              : 65;

          double iconSize = width < 400
              ? 22
              : width < 600
              ? 25
              : width < 900
              ? 29
              : 34;

          double textSize = width < 400
              ? 10
              : width < 600
              ? 11
              : width < 900
              ? 13
              : 15;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: SingleChildScrollView(
                padding: EdgeInsets.all(pagePadding),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(width < 400 ? 18 : 24),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xff29245B),
                            Color(0xff6254C8),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xff6254C8)
                                .withValues(alpha: 0.2),
                            blurRadius: 12,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),

                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.account_balance_wallet,
                            color: Colors.white,
                            size: 35,
                          ),

                          SizedBox(height: 15),

                          Text(
                            'Manage Your Home Expenses',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 7),

                          Text(
                            'Keep track of your daily household spending.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      'Manage Expenses',
                      style: TextStyle(
                        color: Color(0xff29245B),
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 13),

                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(17),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const TodoHome(),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(17),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(17),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.04),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.receipt_long,
                                    color: Color(0xff6254C8),
                                    size: 30,
                                  ),
                                  SizedBox(height: 12),
                                  Text(
                                    'All Expenses',
                                    style: TextStyle(
                                      color: Color(0xff29245B),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'View and manage',
                                    style: TextStyle(
                                      color: Colors.black45,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(17),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const AddExpensePage(),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(17),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(17),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.04),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(
                                    Icons.add_circle,
                                    color: Color(0xff6254C8),
                                    size: 30,
                                  ),
                                  SizedBox(height: 12),
                                  Text(
                                    'Add Expense',
                                    style: TextStyle(
                                      color: Color(0xff29245B),
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    'Add new transaction',
                                    style: TextStyle(
                                      color: Colors.black45,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 27),

                    const Text(
                      'Quick Add Expenses',
                      style: TextStyle(
                        color: Color(0xff29245B),
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const Text(
                      'Tap an item to add an expense quickly',
                      style: TextStyle(
                        color: Colors.black45,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 15),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: expenses.length,

                      gridDelegate:
                      SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: width < 400 ? 8 : 12,
                        mainAxisSpacing: 12,
                        mainAxisExtent: width < 600 ? 110 : 125,
                      ),

                      itemBuilder: (context, index) {
                        return InkWell(
                          borderRadius: BorderRadius.circular(15),

                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AddExpensePage(
                                  initialTitle: expenses[index]['title'],
                                  initialCategory: expenses[index]['category'],
                                ),
                              ),
                            );
                          },

                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 8,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.035),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),

                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: iconBoxSize,
                                  width: iconBoxSize,
                                  decoration: BoxDecoration(
                                    color: const Color(0xff6254C8)
                                        .withValues(alpha: 0.10),
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  child: Icon(
                                    expenses[index]['icon'],
                                    color: const Color(0xff6254C8),
                                    size: iconSize,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Text(
                                  expenses[index]['name'],
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: const Color(0xff29245B),
                                    fontSize: textSize,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:todo/Database%20Pages/dbHelper.dart';
import 'package:todo/Main%20Pages/add_expense_page.dart';

import '../Models/model.dart';

class TodoHome extends StatefulWidget {
  const TodoHome({super.key});

  @override
  State<TodoHome> createState() => _TodoHomeState();
}

class _TodoHomeState extends State<TodoHome> {
  DBHelper dbHelper = DBHelper.getInstance();

  List<Map<String, dynamic>> expenses = [];

  int selectedFilter = 0;
  int selectedYear = DateTime.now().year;
  int selectedListYear = 0;
  int selectedMonth = 0;

  @override
  void initState() {
    super.initState();
    getAllExpenses();
  }

  Future<void> getAllExpenses() async {
    expenses = await dbHelper.fetchAllExpenses();

    List<int> years = getAvailableYears();

    if (years.isNotEmpty && !years.contains(selectedYear)) {
      selectedYear = years.first;
    }

    if (mounted) {
      setState(() {});
    }
  }

  List<int> getAvailableYears() {
    List<int> years = [];

    for (var expense in expenses) {
      DateTime date = DateTime.parse(expense['created_at']);

      if (!years.contains(date.year)) {
        years.add(date.year);
      }
    }

    years.sort((a, b) => b.compareTo(a));

    return years;
  }

  int getYearTotal() {
    int total = 0;

    for (var expense in expenses) {
      DateTime date = DateTime.parse(expense['created_at']);

      if (date.year == selectedYear) {
        total += (expense['amount'] as num).toInt();
      }
    }

    return total;
  }

  List<Map<String, dynamic>> getFilteredExpenses() {
    List<Map<String, dynamic>> filtered = [];

    for (var expense in expenses) {
      DateTime date = DateTime.parse(expense['created_at']);

      if (selectedFilter != 0 && expense['type'] != selectedFilter) {
        continue;
      }

      if (selectedListYear != 0 && date.year != selectedListYear) {
        continue;
      }

      if (selectedMonth != 0 && date.month != selectedMonth) {
        continue;
      }

      filtered.add(expense);
    }

    return filtered;
  }

  Map<String, List<Map<String, dynamic>>> groupExpenses() {
    Map<String, List<Map<String, dynamic>>> grouped = {};

    for (var expense in getFilteredExpenses()) {
      DateTime date = DateTime.parse(expense['created_at']);

      String key =
          '${date.year}-${date.month.toString().padLeft(2, '0')}';

      if (!grouped.containsKey(key)) {
        grouped[key] = [];
      }

      grouped[key]!.add(expense);
    }

    return grouped;
  }

  String getMonthName(String key) {
    List<String> parts = key.split('-');

    int year = int.parse(parts[0]);
    int month = int.parse(parts[1]);

    List<String> months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${months[month - 1]} $year';
  }

  Future<void> deleteExpense(int id) async {
    bool? confirm = await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Expense'),
          content: const Text(
            'Are you sure you want to delete this expense?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      await dbHelper.deleteExpense(id);
      getAllExpenses();
    }
  }

  @override
  Widget build(BuildContext context) {
    List<int> availableYears = getAvailableYears();

    List<int> summaryYears = availableYears.isEmpty
        ? [DateTime.now().year]
        : availableYears;

    Map<String, List<Map<String, dynamic>>> grouped = groupExpenses();

    List<String> monthKeys = grouped.keys.toList()
      ..sort((a, b) => b.compareTo(a));

    List<String> months = [
      'All Months',
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF3F3FA),

      appBar: AppBar(
        backgroundColor: const Color(0xffF3F3FA),
        elevation: 0,
        title: const Text(
          'My Expenses',
          style: TextStyle(
            color: Color(0xff29245B),
            fontWeight: FontWeight.bold,
            fontSize: 23,
          ),
        ),
        iconTheme: const IconThemeData(
          color: Color(0xff29245B),
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          double width = constraints.maxWidth;

          double pagePadding = width < 400 ? 12 : 20;
          double headingSize = width < 600 ? 19 : 23;
          double amountSize = width < 600 ? 34 : 42;
          double iconBoxSize = width < 600 ? 48 : 58;
          double iconSize = width < 600 ? 23 : 29;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: Column(
                children: [
                  // YEAR SUMMARY CARD
                  Container(
                    margin: EdgeInsets.fromLTRB(
                      pagePadding,
                      10,
                      pagePadding,
                      20,
                    ),
                    padding: EdgeInsets.all(width < 600 ? 20 : 28),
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
                              .withValues(alpha: 0.25),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total Expenses',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 15,
                              ),
                            ),

                            DropdownButton<int>(
                              value: selectedYear,
                              dropdownColor: const Color(0xff29245B),
                              underline: const SizedBox(),
                              icon: const Icon(
                                Icons.keyboard_arrow_down,
                                color: Colors.white,
                              ),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                              items: summaryYears.map((year) {
                                return DropdownMenuItem<int>(
                                  value: year,
                                  child: Text(year.toString()),
                                );
                              }).toList(),
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() {
                                    selectedYear = value;
                                  });
                                }
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        Text(
                          '₹ ${getYearTotal()}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: amountSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        const Text(
                          'Combined Cash + Online',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),

                        const SizedBox(height: 22),

                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.calendar_month,
                                      color: Colors.white70,
                                    ),
                                    SizedBox(height: 7),
                                    Text(
                                      'Yearly Spending',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Icon(
                                      Icons.account_balance_wallet,
                                      color: Colors.white70,
                                    ),
                                    SizedBox(height: 7),
                                    Text(
                                      'Yearly Overview',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // TRANSACTIONS TITLE
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: pagePadding),
                    child: Row(
                      children: [
                        Text(
                          'Transactions',
                          style: TextStyle(
                            color: const Color(0xff29245B),
                            fontSize: headingSize,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // CASH ONLINE FILTER
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: pagePadding),
                    child: Row(
                      children: [
                        ChoiceChip(
                          label: const Text('All'),
                          selected: selectedFilter == 0,
                          selectedColor: const Color(0xff6254C8),
                          labelStyle: TextStyle(
                            color: selectedFilter == 0
                                ? Colors.white
                                : const Color(0xff29245B),
                          ),
                          onSelected: (value) {
                            setState(() {
                              selectedFilter = 0;
                            });
                          },
                        ),

                        const SizedBox(width: 8),

                        ChoiceChip(
                          label: const Text('Cash'),
                          selected: selectedFilter == 1,
                          selectedColor: Colors.green,
                          labelStyle: TextStyle(
                            color: selectedFilter == 1
                                ? Colors.white
                                : Colors.green,
                          ),
                          onSelected: (value) {
                            setState(() {
                              selectedFilter = 1;
                            });
                          },
                        ),

                        const SizedBox(width: 8),

                        ChoiceChip(
                          label: const Text('Online'),
                          selected: selectedFilter == 2,
                          selectedColor: Colors.blue,
                          labelStyle: TextStyle(
                            color: selectedFilter == 2
                                ? Colors.white
                                : Colors.blue,
                          ),
                          onSelected: (value) {
                            setState(() {
                              selectedFilter = 2;
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  // YEAR AND MONTH FILTER
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      pagePadding,
                      5,
                      pagePadding,
                      12,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xff6254C8)
                                    .withValues(alpha: 0.2),
                              ),
                            ),
                            child: DropdownButton<int>(
                              value: selectedListYear,
                              isExpanded: true,
                              underline: const SizedBox(),
                              icon: const Icon(
                                Icons.keyboard_arrow_down,
                                color: Color(0xff6254C8),
                              ),
                              items: [
                                const DropdownMenuItem(
                                  value: 0,
                                  child: Text('All Years'),
                                ),
                                ...availableYears.map((year) {
                                  return DropdownMenuItem(
                                    value: year,
                                    child: Text(year.toString()),
                                  );
                                }),
                              ],
                              onChanged: (value) {
                                setState(() {
                                  selectedListYear = value!;
                                });
                              },
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xff6254C8)
                                    .withValues(alpha: 0.2),
                              ),
                            ),
                            child: DropdownButton<int>(
                              value: selectedMonth,
                              isExpanded: true,
                              underline: const SizedBox(),
                              icon: const Icon(
                                Icons.keyboard_arrow_down,
                                color: Color(0xff6254C8),
                              ),
                              items: List.generate(13, (index) {
                                return DropdownMenuItem(
                                  value: index,
                                  child: Text(months[index]),
                                );
                              }),
                              onChanged: (value) {
                                setState(() {
                                  selectedMonth = value!;
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // EXPENSE LIST
                  Expanded(
                    child: monthKeys.isEmpty
                        ? const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.receipt_long,
                            size: 65,
                            color: Colors.black26,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'No Expenses Found',
                            style: TextStyle(
                              fontSize: 17,
                              color: Colors.black45,
                            ),
                          ),
                        ],
                      ),
                    )
                        : ListView.builder(
                      padding: EdgeInsets.fromLTRB(
                        pagePadding,
                        0,
                        pagePadding,
                        90,
                      ),
                      itemCount: monthKeys.length,
                      itemBuilder: (context, index) {
                        String monthKey = monthKeys[index];

                        List<Map<String, dynamic>> monthExpenses =
                        grouped[monthKey]!;

                        int monthTotal = 0;

                        for (var expense in monthExpenses) {
                          monthTotal +=
                              (expense['amount'] as num).toInt();
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // MONTH HEADER
                            Padding(
                              padding: const EdgeInsets.only(
                                top: 12,
                                bottom: 10,
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xff6254C8)
                                          .withValues(alpha: 0.12),
                                      borderRadius:
                                      BorderRadius.circular(10),
                                    ),
                                    child: const Icon(
                                      Icons.calendar_month,
                                      color: Color(0xff6254C8),
                                      size: 18,
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  Text(
                                    getMonthName(monthKey),
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xff29245B),
                                    ),
                                  ),

                                  const Spacer(),

                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 7,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xff6254C8)
                                          .withValues(alpha: 0.1),
                                      borderRadius:
                                      BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      '₹ $monthTotal',
                                      style: const TextStyle(
                                        color: Color(0xff6254C8),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // EXPENSE CARDS
                            ...monthExpenses.map((expense) {
                              DateTime date = DateTime.parse(
                                expense['created_at'],
                              );

                              bool isCash = expense['type'] == 1;

                              return Container(
                                margin: const EdgeInsets.only(
                                  bottom: 10,
                                ),
                                padding: EdgeInsets.all(
                                  width < 600 ? 13 : 18,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(17),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black
                                          .withValues(alpha: 0.04),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      height: iconBoxSize,
                                      width: iconBoxSize,
                                      decoration: BoxDecoration(
                                        color: isCash
                                            ? Colors.green.withValues(
                                          alpha: 0.12,
                                        )
                                            : Colors.blue.withValues(
                                          alpha: 0.12,
                                        ),
                                        borderRadius:
                                        BorderRadius.circular(14),
                                      ),
                                      child: Icon(
                                        isCash
                                            ? Icons.payments
                                            : Icons
                                            .account_balance_wallet,
                                        color: isCash
                                            ? Colors.green
                                            : Colors.blue,
                                        size: iconSize,
                                      ),
                                    ),

                                    const SizedBox(width: 12),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            expense['title'] ?? '',
                                            style: TextStyle(
                                              color: const Color(
                                                0xff29245B,
                                              ),
                                              fontWeight: FontWeight.bold,
                                              fontSize:
                                              width < 600 ? 15 : 18,
                                            ),
                                          ),

                                          if ((expense['desc'] ?? '')
                                              .toString()
                                              .isNotEmpty)
                                            Padding(
                                              padding:
                                              const EdgeInsets.only(
                                                top: 3,
                                              ),
                                              child: Text(
                                                expense['desc'],
                                                style: TextStyle(
                                                  color: Colors.black54,
                                                  fontSize: width < 600
                                                      ? 12
                                                      : 14,
                                                ),
                                              ),
                                            ),

                                          const SizedBox(height: 6),

                                          Wrap(
                                            spacing: 8,
                                            crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                            children: [
                                              Text(
                                                '${date.day}/${date.month}/${date.year}',
                                                style: const TextStyle(
                                                  color: Colors.black45,
                                                  fontSize: 11,
                                                ),
                                              ),

                                              Container(
                                                padding: const EdgeInsets
                                                    .symmetric(
                                                  horizontal: 7,
                                                  vertical: 3,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: isCash
                                                      ? Colors.green
                                                      .withValues(
                                                      alpha: 0.1)
                                                      : Colors.blue
                                                      .withValues(
                                                      alpha: 0.1),
                                                  borderRadius:
                                                  BorderRadius
                                                      .circular(8),
                                                ),
                                                child: Text(
                                                  isCash
                                                      ? 'Cash'
                                                      : 'Online',
                                                  style: TextStyle(
                                                    color: isCash
                                                        ? Colors.green
                                                        : Colors.blue,
                                                    fontSize: 10,
                                                    fontWeight:
                                                    FontWeight.bold,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),

                                    const SizedBox(width: 8),

                                    Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          '₹ ${expense['amount']}',
                                          style: TextStyle(
                                            color: const Color(
                                              0xff29245B,
                                            ),
                                            fontWeight: FontWeight.bold,
                                            fontSize:
                                            width < 600 ? 16 : 19,
                                          ),
                                        ),

                                        PopupMenuButton(
                                          padding: EdgeInsets.zero,
                                          icon: const Icon(
                                            Icons.more_vert,
                                            color: Colors.black45,
                                            size: 20,
                                          ),
                                          itemBuilder: (context) {
                                            return [
                                              const PopupMenuItem(
                                                value: 'edit',
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      Icons.edit,
                                                      size: 18,
                                                    ),
                                                    SizedBox(width: 8),
                                                    Text('Edit'),
                                                  ],
                                                ),
                                              ),
                                              const PopupMenuItem(
                                                value: 'delete',
                                                child: Row(
                                                  children: [
                                                    Icon(
                                                      Icons.delete,
                                                      color: Colors.red,
                                                      size: 18,
                                                    ),
                                                    SizedBox(width: 8),
                                                    Text('Delete'),
                                                  ],
                                                ),
                                              ),
                                            ];
                                          },
                                          onSelected: (value) async {
                                            if (value == 'edit') {
                                              ExpenseModel model =
                                              ExpenseModel.fromMap(
                                                expense,
                                              );

                                              bool? result =
                                              await Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) {
                                                    return AddExpensePage(
                                                      expense: model,
                                                    );
                                                  },
                                                ),
                                              );

                                              if (result == true) {
                                                getAllExpenses();
                                              }
                                            }

                                            if (value == 'delete') {
                                              deleteExpense(
                                                expense['id'],
                                              );
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            }),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff6254C8),
        foregroundColor: Colors.white,
        elevation: 5,
        onPressed: () async {
          bool? result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return const AddExpensePage();
              },
            ),
          );

          if (result == true) {
            getAllExpenses();
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

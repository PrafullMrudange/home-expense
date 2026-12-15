
import 'package:flutter/material.dart';
import 'package:todo/Database%20Pages/dbHelper.dart';

import '../Models/model.dart';

class AddExpensePage extends StatefulWidget {
  final ExpenseModel? expense;
  final String? initialTitle;
  final String? initialCategory;

  const AddExpensePage({
    super.key,
    this.expense,
    this.initialTitle,
    this.initialCategory,
  });

  @override
  State<AddExpensePage> createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  DBHelper dbHelper = DBHelper.getInstance();

  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  int selectedType = 1;
  String selectedCategory = 'Other';
  DateTime selectedDate = DateTime.now();

  List<String> categories = [
    'Wi-Fi',
    'Water',
    'Electricity',
    'Grocery',
    'TV Recharge',
    'Milk Man',
    'Grains',
    'Gas Cylinder',
    'Mobile',
    'Cleaning',
    'Vegetables',
    'Medicines',
    'Internet',
    'Fruits',
    'Snacks',
    'Maintenance',
    'Newspaper',
    'Laundry',
    'Parking',
    'Petrol',
    'Transport',
    'School Fees',
    'Tuition',
    'Personal Care',
    'Home Repair',
    'Eating Out',
    'Shopping',
    'Other',
  ];

  Map<String, IconData> categoryIcons = {
    'Wi-Fi': Icons.wifi,
    'Water': Icons.water_drop,
    'Electricity': Icons.bolt,
    'Grocery': Icons.shopping_cart,
    'TV Recharge': Icons.tv,
    'Milk Man': Icons.local_drink,
    'Grains': Icons.grain,
    'Gas Cylinder': Icons.local_fire_department,
    'Mobile': Icons.phone_android,
    'Cleaning': Icons.cleaning_services,
    'Vegetables': Icons.eco,
    'Medicines': Icons.medical_services,
    'Internet': Icons.language,
    'Fruits': Icons.apple,
    'Snacks': Icons.fastfood,
    'Maintenance': Icons.home_repair_service,
    'Newspaper': Icons.newspaper,
    'Laundry': Icons.local_laundry_service,
    'Parking': Icons.local_parking,
    'Petrol': Icons.local_gas_station,
    'Transport': Icons.directions_bus,
    'School Fees': Icons.school,
    'Tuition': Icons.menu_book,
    'Personal Care': Icons.person,
    'Home Repair': Icons.handyman,
    'Eating Out': Icons.restaurant,
    'Shopping': Icons.shopping_bag,
    'Other': Icons.more_horiz,
  };

  @override
  void initState() {
    super.initState();

    if (widget.expense != null) {
      titleController.text = widget.expense!.title;
      descController.text = widget.expense!.desc;
      amountController.text = widget.expense!.amount.toString();

      selectedType = widget.expense!.type;

      selectedCategory = categories.contains(widget.expense!.category)
          ? widget.expense!.category
          : 'Other';

      selectedDate = DateTime.parse(widget.expense!.createdAt);
    } else {
      titleController.text = widget.initialTitle ?? '';

      selectedCategory = categories.contains(widget.initialCategory)
          ? widget.initialCategory!
          : 'Other';
    }
  }

  Future<void> selectCategory() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.70,
            child: Column(
              children: [
                const SizedBox(height: 12),

                Container(
                  height: 5,
                  width: 45,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Select Category',
                  style: TextStyle(
                    color: Color(0xff29245B),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  'Choose your expense category',
                  style: TextStyle(
                    color: Colors.black45,
                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 18),

                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                    itemCount: categories.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      mainAxisExtent: 75,
                    ),
                    itemBuilder: (context, index) {
                      String category = categories[index];
                      bool isSelected = selectedCategory == category;

                      return InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () {
                          setState(() {
                            selectedCategory = category;
                          });

                          Navigator.pop(context);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xff6254C8)
                                .withValues(alpha: 0.12)
                                : const Color(0xffF3F3FA),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xff6254C8)
                                  : Colors.transparent,
                              width: 1.5,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                height: 38,
                                width: 38,
                                decoration: BoxDecoration(
                                  color: const Color(0xff6254C8)
                                      .withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: Icon(
                                  categoryIcons[category] ??
                                      Icons.category_outlined,
                                  color: const Color(0xff6254C8),
                                  size: 21,
                                ),
                              ),

                              const SizedBox(width: 9),

                              Expanded(
                                child: Text(
                                  category,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: const Color(0xff29245B),
                                    fontSize: 13,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.w600,
                                  ),
                                ),
                              ),

                              if (isSelected)
                                const Icon(
                                  Icons.check_circle,
                                  color: Color(0xff6254C8),
                                  size: 18,
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> selectDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xff6254C8),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xff29245B),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  Future<void> addExpense() async {
    String title = titleController.text.trim();
    String desc = descController.text.trim();
    String amountText = amountController.text.trim();

    if (title.isEmpty || amountText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter title and amount'),
        ),
      );
      return;
    }

    int? amount = int.tryParse(amountText);

    if (amount == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid amount'),
        ),
      );
      return;
    }

    ExpenseModel expense = ExpenseModel(
      id: widget.expense?.id,
      title: title,
      desc: desc,
      amount: amount,
      type: selectedType,
      category: selectedCategory,
      createdAt: selectedDate.toIso8601String(),
    );

    if (widget.expense == null) {
      await dbHelper.insertExpense(expense);
    } else {
      await dbHelper.updateExpense(expense);
    }

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    amountController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF3F3FA),

      appBar: AppBar(
        backgroundColor: const Color(0xffF3F3FA),
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Color(0xff29245B),
        ),
        title: Text(
          widget.expense == null ? 'Add Expense' : 'Update Expense',
          style: const TextStyle(
            color: Color(0xff29245B),
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          double width = constraints.maxWidth;

          double pagePadding = width < 400 ? 16 : 25;
          double headingSize = width < 600 ? 17 : 20;
          double fieldHeight = width < 600 ? 55 : 65;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 700,
              ),
              child: SingleChildScrollView(
                padding: EdgeInsets.all(pagePadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER CARD

                    Container(
                      width: double.infinity,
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
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xff6254C8)
                                .withValues(alpha: 0.2),
                            blurRadius: 12,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: width < 600 ? 50 : 60,
                            width: width < 600 ? 50 : 60,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: Icon(
                              widget.expense == null
                                  ? Icons.add_card
                                  : Icons.edit,
                              color: Colors.white,
                              size: width < 600 ? 27 : 34,
                            ),
                          ),

                          const SizedBox(width: 15),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.expense == null
                                      ? 'New Expense'
                                      : 'Edit Expense',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: width < 600 ? 19 : 23,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                const Text(
                                  'Enter your expense details below',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // TITLE

                    Text(
                      'Expense Title',
                      style: TextStyle(
                        color: const Color(0xff29245B),
                        fontSize: headingSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      height: fieldHeight,
                      child: TextField(
                        controller: titleController,
                        decoration: InputDecoration(
                          hintText: 'Enter expense title',
                          prefixIcon: const Icon(
                            Icons.edit_note,
                            color: Color(0xff6254C8),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(
                              color: const Color(0xff6254C8)
                                  .withValues(alpha: 0.15),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(
                              color: Color(0xff6254C8),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // DESCRIPTION

                    Text(
                      'Description',
                      style: TextStyle(
                        color: const Color(0xff29245B),
                        fontSize: headingSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    TextField(
                      controller: descController,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Enter description (optional)',
                        prefixIcon: const Padding(
                          padding: EdgeInsets.only(bottom: 40),
                          child: Icon(
                            Icons.description_outlined,
                            color: Color(0xff6254C8),
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide(
                            color: const Color(0xff6254C8)
                                .withValues(alpha: 0.15),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(
                            color: Color(0xff6254C8),
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // AMOUNT

                    Text(
                      'Amount',
                      style: TextStyle(
                        color: const Color(0xff29245B),
                        fontSize: headingSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    SizedBox(
                      height: fieldHeight,
                      child: TextField(
                        controller: amountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: 'Enter amount',
                          prefixIcon: const Icon(
                            Icons.currency_rupee,
                            color: Color(0xff6254C8),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide(
                              color: const Color(0xff6254C8)
                                  .withValues(alpha: 0.15),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: const BorderSide(
                              color: Color(0xff6254C8),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // CATEGORY

                    Text(
                      'Expense Category',
                      style: TextStyle(
                        color: const Color(0xff29245B),
                        fontSize: headingSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: selectCategory,
                      child: Container(
                        height: fieldHeight,
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: const Color(0xff6254C8)
                                .withValues(alpha: 0.15),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              categoryIcons[selectedCategory] ??
                                  Icons.category_outlined,
                              color: const Color(0xff6254C8),
                              size: 23,
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Text(
                                selectedCategory,
                                style: const TextStyle(
                                  color: Color(0xff29245B),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),

                            const Icon(
                              Icons.keyboard_arrow_down,
                              color: Color(0xff6254C8),
                              size: 25,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // PAYMENT TYPE

                    Text(
                      'Payment Type',
                      style: TextStyle(
                        color: const Color(0xff29245B),
                        fontSize: headingSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    RadioGroup<int>(
                      groupValue: selectedType,
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            selectedType = value;
                          });
                        }
                      },
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: selectedType == 1
                                      ? Colors.green
                                      : Colors.green.withValues(alpha: 0.15),
                                  width: selectedType == 1 ? 1.5 : 1,
                                ),
                              ),
                              child: RadioListTile<int>(
                                value: 1,
                                activeColor: Colors.green,
                                title: const Text(
                                  'Cash',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xff29245B),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: selectedType == 2
                                      ? Colors.blue
                                      : Colors.blue.withValues(alpha: 0.15),
                                  width: selectedType == 2 ? 1.5 : 1,
                                ),
                              ),
                              child: RadioListTile<int>(
                                value: 2,
                                activeColor: Colors.blue,
                                title: const Text(
                                  'Online',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xff29245B),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 22),

                    // DATE

                    Text(
                      'Expense Date',
                      style: TextStyle(
                        color: const Color(0xff29245B),
                        fontSize: headingSize,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xff6254C8)
                              .withValues(alpha: 0.15),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.calendar_month,
                            color: Color(0xff6254C8),
                            size: 25,
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: Text(
                              '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                              style: const TextStyle(
                                color: Color(0xff29245B),
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          TextButton.icon(
                            onPressed: selectDate,
                            icon: const Icon(Icons.edit_calendar),
                            label: const Text('Change'),
                            style: TextButton.styleFrom(
                              foregroundColor: const Color(0xff6254C8),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // SAVE BUTTON

                    SizedBox(
                      width: double.infinity,
                      height: width < 600 ? 55 : 62,
                      child: ElevatedButton(
                        onPressed: addExpense,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff6254C8),
                          foregroundColor: Colors.white,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Text(
                          widget.expense == null
                              ? 'Save Expense'
                              : 'Update Expense',
                          style: TextStyle(
                            fontSize: width < 600 ? 16 : 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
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

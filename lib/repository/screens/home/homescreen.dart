import 'package:flutter/material.dart';
import 'package:expense_manager_app/core/auth_service.dart';
import 'package:expense_manager_app/repository/widgets/uihelper.dart';
import 'package:expense_manager_app/repository/screens/transactions/add.dart';

class HomeScreen extends StatefulWidget {
 const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService authService = AuthService();

  String name = "";

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    try {
      final response = await authService.getUser();
      setState(() {
        name = response.data['name'];
      });
    } catch (e) {
      print("Error fetching user: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0, top: 16.0),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Uihelper.customText(
                          text: "Welcome back,",
                          size: 14,
                          color: Colors.black54,
                          fontweight: FontWeight.w400,
                        ),
                        Uihelper.customText(
                          text: name,
                          size: 20,
                          color: Colors.black87,
                          fontweight: FontWeight.w700,
                        ),
                      ],
                    ),
                    Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: Icon(
                        Icons.notifications_none_rounded,
                        size: 28,
                        color: Colors.black54,
                      ),
                    ),
                    SizedBox(width: 14),
                    GestureDetector(
                      onTap: () {},
                      child: Icon(
                        Icons.account_circle,
                        size: 36,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B5FAD),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF0B5FAD).withOpacity(0.25),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Uihelper.customText(
                        text: "Total Balance",
                        size: 14,
                        color: Colors.white70,
                        fontweight: FontWeight.w400,
                      ),
                      SizedBox(height: 4),
                      Uihelper.customText(
                        text: "\$ 0.00",
                        size: 28,
                        color: Colors.white,
                        fontweight: FontWeight.w700,
                      ),
                      SizedBox(height: 4),
                      Uihelper.customText(
                        text: "+2.4% this month",
                        size: 14,
                        color: Colors.greenAccent.shade100,
                        fontweight: FontWeight.w500,
                      ),
                      SizedBox(height: 18),
                      Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                // Handle add money action
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 10),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Uihelper.customText(
                                  text: "Transfer",
                                  size: 15,
                                  color: const Color(0xFF0B5FAD),
                                  fontweight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => const AddTransactionScreen()));
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 10),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Uihelper.customText(
                                  text: "Add Transaction",
                                  size: 15,
                                  color: const Color(0xFF0B5FAD),
                                  fontweight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  "AI Insights",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F6EC),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.lightbulb,
                          size: 24,
                          color: const Color(0xFF1E7A46),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Uihelper.customText(
                              text: "Spending is down by 20%",
                              size: 15,
                              color: const Color(0xFF1E7A46),
                              fontweight: FontWeight.w600,
                            ),
                            SizedBox(height: 4),
                            Uihelper.customText(
                              text: "Discretionary spend fell vs last week",
                              size: 13,
                              color: const Color(0xFF1E7A46),
                              fontweight: FontWeight.w400,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFCEEE3),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.stars,
                          size: 24,
                          color: const Color(0xFFB2540F),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Uihelper.customText(
                              text: "You're close to a savings goal",
                              size: 15,
                              color: const Color(0xFFB2540F),
                              fontweight: FontWeight.w600,
                            ),
                            SizedBox(height: 4),
                            Uihelper.customText(
                              text: "\$120 more to reach your \"Vacation\" goal",
                              size: 13,
                              color: const Color(0xFFB2540F),
                              fontweight: FontWeight.w400,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  "Quick Actions",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        // Handle add money action
                      },
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDCEBFA),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.arrow_upward,
                              size: 26,
                              color: const Color(0xFF0B5FAD),
                            ),
                          ),
                          SizedBox(height: 6),
                          Uihelper.customText(
                            text: "Send",
                            size: 13,
                            color: Colors.black87,
                            fontweight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Handle add money action
                      },
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFCE4DC),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.article_outlined,
                              size: 26,
                              color: const Color(0xFFB2360F),
                            ),
                          ),
                          SizedBox(height: 6),
                          Uihelper.customText(
                            text: "Pay Bills",
                            size: 13,
                            color: Colors.black87,
                            fontweight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Handle add money action
                      },
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE1F5DC),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.insert_chart,
                              size: 26,
                              color: const Color(0xFF1E8035),
                            ),
                          ),
                          SizedBox(height: 6),
                          Uihelper.customText(
                            text: "Invest",
                            size: 13,
                            color: Colors.black87,
                            fontweight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Handle add money action
                      },
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEBE1FA),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.credit_card,
                              size: 26,
                              color: const Color(0xFF5B1FA8),
                            ),
                          ),
                          SizedBox(height: 6),
                          Uihelper.customText(
                            text: "Card",
                            size: 13,
                            color: Colors.black87,
                            fontweight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  "Recent Transactions",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 2),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFF5F6F8),
                      child: Icon(Icons.shopping_cart, color: Colors.black54, size: 20),
                    ),
                    title: Text('Grocery Store', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                    subtitle: Text('Jan 1, 2024', style: TextStyle(color: Colors.black54, fontSize: 13)),
                    trailing: Text('-\$50.00', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600)),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 2),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFF5F6F8),
                      child: Icon(Icons.local_gas_station, color: Colors.black54, size: 20),
                    ),
                    title: Text('Gas Station', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                    subtitle: Text('Jan 2, 2024', style: TextStyle(color: Colors.black54, fontSize: 13)),
                    trailing: Text('-\$30.00', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600)),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 2),
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFFF5F6F8),
                      child: Icon(Icons.local_gas_station, color: Colors.black54, size: 20),
                    ),
                    title: Text('Gas Station', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                    subtitle: Text('Jan 2, 2024', style: TextStyle(color: Colors.black54, fontSize: 13)),
                    trailing: Text('-\$30.00', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w600)),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
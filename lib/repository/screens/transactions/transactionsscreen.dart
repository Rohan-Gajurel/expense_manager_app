import 'package:flutter/material.dart';
import 'package:expense_manager_app/core/auth_service.dart';
import 'package:expense_manager_app/repository/widgets/uihelper.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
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
      print('Error loading user: $e');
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
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.all(8),
                        backgroundColor: Colors.white,
                      ),
                      onPressed: (){
                        Navigator.pop(context);
                    }, 
                      child: Icon(Icons.arrow_back, size: 20, color: Colors.black54),
                    ),
                    Spacer(),
                    Text(
                      "Transactions",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    Spacer(),
                    IconButton(
                      icon: Icon(Icons.menu_outlined, color: Colors.black54),
                      onPressed: () {
                        // Handle menu action
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              // Search bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Search transactions',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Color(0xFFF5F6F8),
                  ),
                ),
              ),

              // Filter and sort options
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                decoration: BoxDecoration(
                  color: Color(0xFFF5F6F8),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children:[
                    Row(children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: EdgeInsets.all(8),
                          backgroundColor: Colors.white,
                        ),
                        onPressed: () {}, child: Uihelper.customText(text: "All", size: 14, color: Colors.black54, fontweight: FontWeight.w600)),
                        Spacer(),
                        ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: EdgeInsets.all(8),
                          backgroundColor: Colors.white,
                        ),
                        onPressed: () {}, child: Uihelper.customText(text: "Income", size: 14, color: Colors.black54, fontweight: FontWeight.w600)),
                        Spacer(),
                        ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: EdgeInsets.all(8),
                          backgroundColor: Colors.white,
                        ),
                        onPressed: () {}, child: Uihelper.customText(text: "Expenses", size: 14, color: Colors.black54, fontweight: FontWeight.w600)),
                    ],)
                  ]
                ),
              ),
              SizedBox(height: 15),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(235, 245, 246, 248),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    "Today",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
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
                    trailing: Text('+\$50.00', style: TextStyle(color: const Color.fromARGB(255, 24, 150, 30), fontWeight: FontWeight.w600)),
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
              ),
              SizedBox(height: 15),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(235, 245, 246, 248),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    "Yesterday",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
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
                    trailing: Text('+\$50.00', style: TextStyle(color: const Color.fromARGB(255, 24, 150, 30), fontWeight: FontWeight.w600)),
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
              ),
              SizedBox(height: 20),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(235, 245, 246, 248),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Text(
                    "Dec 20",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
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
                    trailing: Text('+\$50.00', style: TextStyle(color: const Color.fromARGB(255, 24, 150, 30), fontWeight: FontWeight.w600)),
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
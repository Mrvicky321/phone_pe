import 'package:flutter/material.dart';
import 'package:phone_pe/phone_pe_ui/alerts_screen.dart';
import 'package:phone_pe/phone_pe_ui/home_screen.dart';
import 'package:phone_pe/phone_pe_ui/search_screen.dart';

import 'history_screen.dart';

class PhonepeNavitionButton extends StatefulWidget {
  const PhonepeNavitionButton({super.key});

  @override
  State<PhonepeNavitionButton> createState() => _PhonepeNavitionButtonState();
}

class _PhonepeNavitionButtonState extends State<PhonepeNavitionButton> {

  int _selectedIndex = 0;

  List<Widget> screens = [
   // HomeScreen(),
    SearchScreen(),
    AlertsScreen(),
    HistoryScreen(),
  ];

  void _onTapedItem(int index){
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openScanner(){
    Navigator.push(context, MaterialPageRoute(builder: (context) => SearchScreen(),));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_selectedIndex],
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 70),
        child: FloatingActionButton(
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50)
          ),
          backgroundColor: Colors.deepPurple,
          onPressed: _openScanner,
          child: Icon(Icons.qr_code, color: Colors.white,),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,


      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            buildBtnNavItem(context, Icons.home, "Home", 0),
            buildBtnNavItem(context, Icons.search, "Search", 1),
            SizedBox(width: 48,),
            buildBtnNavItem(context, Icons.notifications, "Alert", 2),
            buildBtnNavItem(context, Icons.history, "History", 3),
          ],
        ),
      ),
    );
  }

  Widget buildBtnNavItem(BuildContext context, IconData icon, String label, int index){
    final screenHeight = MediaQuery.of(context).size.height;

    bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () => _onTapedItem(index),
      child: SizedBox(
        height: screenHeight/20,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? Colors.black : Colors.grey,),
            Text(label, style: TextStyle(color: isSelected ? Colors.black87 : Colors.grey, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),)
          ],
        ),
      ),
    );
  }
}
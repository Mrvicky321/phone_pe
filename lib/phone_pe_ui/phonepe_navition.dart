import 'package:flutter/material.dart';
import 'package:phone_pe/phone_pe_ui/search_screen.dart';
import 'alerts_screen.dart';
import 'history_screen.dart';
import 'home_screen.dart';

class PhonepeNavition extends StatefulWidget {
  const PhonepeNavition({super.key});

  @override
  State<PhonepeNavition> createState() => _PhonepeNavitionState();
}

class _PhonepeNavitionState extends State<PhonepeNavition> {

  int _selectedIndext=0;
  List<Widget> screens=[
    HomeScreen(),
    SearchScreen(),
    AlertsScreen(),
    HistoryScreen(),
  ];

  void _onTapedItem(int index){
    setState(() {
      _selectedIndext=index;
    });
  }


  void _openScanner(){
    Navigator.push(context, MaterialPageRoute(builder: (context) => SearchScreen(),));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_selectedIndext],

      floatingActionButton: Padding(
        padding: const EdgeInsets.only(top: 70),
        child: FloatingActionButton(
          elevation: 0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50)
          ),
          backgroundColor: Colors.deepPurple,
          onPressed: _openScanner,
          child: Icon(Icons.qr_code_scanner, color: Colors.white,size: 30,),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,


      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            buildBtnNavItem(context, Icons.home, "Home", 0,),
            buildBtnNavItem(context, Icons.search, "Search", 1),
            SizedBox(width: 48,),
            buildBtnNavItem(context, Icons.notifications, "Alert", 2),
            buildBtnNavItem(context, Icons.history, "History", 3),
          ],
      ),),

    );
  }

  Widget buildBtnNavItem(BuildContext context, IconData icon, String label, int index){
    final screenHeight = MediaQuery.of(context).size.height;
    bool isSelected = _selectedIndext == index;
    return GestureDetector(
      onTap: () => _onTapedItem(index),
      child: SizedBox(height: screenHeight/10,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? Colors.black : Colors.grey,),
          Text(label, style: TextStyle(color: isSelected ? Colors.black87 : Colors.grey, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),)
        ],
      ),),
    );
  }
}

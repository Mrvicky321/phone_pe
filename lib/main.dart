import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:phone_pe/phone_pe_ui/phonepe_navition.dart';
import 'package:phone_pe/phone_pe_ui/phonepe_navition_button.dart';

void main()
{
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PhonepeNavition(),
    );
  }
}

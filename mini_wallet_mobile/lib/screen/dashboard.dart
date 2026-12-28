import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget {
  const new({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mini Wallet"),
      ),
      body: Column(
        children: [
          Text("Transfer Results"),
          SizedBox(height: 20,),
          Text("Total fees collected"),
          
        ],
      ),
    );
  }
}
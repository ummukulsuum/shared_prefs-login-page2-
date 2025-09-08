import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
   String? data;
  Future getData() async{
    final prefs=await SharedPreferences.getInstance();
    setState(() {
      data=prefs.getString('name');
    });
  }
  @override
  void initState() {
    getData();
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('HOME'),centerTitle: true,backgroundColor: Colors.blue,),
      body: Center(
        child: Text(data?? 'null'),
      ),
    );
  }
}
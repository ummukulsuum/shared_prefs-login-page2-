import 'package:flutter/material.dart';
import 'package:prefs/home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController nameController=TextEditingController();
  TextEditingController emailController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('LOGIN'),centerTitle: true,backgroundColor: Colors.amberAccent,),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(border: OutlineInputBorder(),labelText: 'name'),
            ),
            SizedBox(height: 20,),
             TextField(
              controller: emailController,
              decoration: InputDecoration(border: OutlineInputBorder(),labelText: 'email'),
            ),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: ()async{
              final prefs=await SharedPreferences.getInstance();
              prefs.setString('name', nameController.text);
              prefs.setString('email', emailController.text);
              
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Home()));}, child: Text('Login'))
          ],
        ),
      ),
    );
  }
}
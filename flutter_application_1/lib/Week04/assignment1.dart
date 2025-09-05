import 'package:flutter/material.dart';

class Assignment1 extends StatefulWidget {
  const Assignment1({super.key});

  @override
  State<Assignment1> createState() => _Assignment1State();
}

class _Assignment1State extends State<Assignment1> {
 final String user = 'admin';
  TextEditingController loginusername = TextEditingController();
  final String password = '1234';
  TextEditingController loginpassword = TextEditingController();
  String text = '';

  void Login() {
    setState(() {
      if (loginusername.text == user && loginpassword.text == password){
        text = 'Welcome admin';
      } else {
        text = 'Wrong username or password';
      }
    });
  }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
        backgroundColor: Colors.blue,
        shadowColor: Colors.black,
        elevation: 3,
    ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(controller: loginusername,
            decoration: InputDecoration(
              labelText: 'Username',
            ),),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16,3,16,16),
            child: TextField(controller: loginpassword,
            decoration: InputDecoration(
              labelText: 'Password',
            ),),
          ),
          ElevatedButton(
            onPressed: Login,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ), child: Text('Login'),
          ),
          Text(text, 
            style:
              const TextStyle(color: Colors.red) 
            ,)
        ],
      ),
    );
  }
}
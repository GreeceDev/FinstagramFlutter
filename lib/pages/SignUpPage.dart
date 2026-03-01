import 'package:flutter/material.dart';
class SignUpPage extends StatefulWidget{
  const SignUpPage({super.key});

  
  @override
  State<StatefulWidget> createState() {
    return _SignUpPagestate();
    
  }
}
class _SignUpPagestate extends State<SignUpPage>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Container(color: Color.fromRGBO(48, 143, 56, 1),),);
  }
  
}
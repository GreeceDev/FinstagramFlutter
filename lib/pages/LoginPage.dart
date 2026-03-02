import 'package:flutter/material.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _Loginpagestate();
}

class _Loginpagestate extends State<Loginpage> {
  late double _deviceHeight;
  late double _deviceWidth;
 final GlobalKey<FormState> _loginFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    _deviceHeight = MediaQuery.of(context).size.height;
    _deviceWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: _deviceWidth * 0.05),
          height: _deviceHeight,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _titleText(),
                _loginFormField(),
                _loginButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _titleText() {
    return const Text(
      'Finstagram',
      style: TextStyle(
        color: Colors.black,
        fontSize: 30,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _loginFormField() {
    return Container(
      height: _deviceHeight * 0.2,
      key: _loginFormKey,
      child: Form(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [_emailFormField(),_passwordFormField(),_registerPageLink()],
          
        ),
      ),
    );
  }
  Widget _passwordFormField() {
    return TextFormField( 
      decoration: const InputDecoration(
        hintText: 'Password',
        border: OutlineInputBorder(),

      ),
    );
  }
Widget _emailFormField() {
    return TextFormField( 
      decoration: const InputDecoration(
        hintText: 'Email',
        border: OutlineInputBorder(),

      ),
    );
  }
  Widget _loginButton() {
    return MaterialButton(
      onPressed: _loginUser,
      minWidth: double.infinity,
      height: 50,
      color: Colors.red,
      child: const Text(
        'Login',
        style: TextStyle(
          color: Color.fromARGB(255, 247, 245, 245),
          fontSize: 25,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  Widget _registerPageLink() {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/signup'),
      child: const Text(
        'Don\'t have an account? Register',
        style: TextStyle(
          color: Color.fromARGB(158, 0, 0, 0),
          fontSize: 16,
        ),
      ),
    );
   
  }
  void _loginUser() {
    if(_loginFormKey.currentState!.validate()) {
      _loginFormKey.currentState!.save();
    }
  }
}

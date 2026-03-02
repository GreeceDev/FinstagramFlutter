import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPagestate();
}

class _SignUpPagestate extends State<SignUpPage> {
  late double _deviceWidth;
  late double _deviceHeight;

  @override
  Widget build(BuildContext context) {
    _deviceWidth = MediaQuery.of(context).size.width;
    _deviceHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: _deviceWidth * 0.05),
            height: _deviceHeight,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _titleText(),
                  const SizedBox(height: 40),
                  _registerFormField(),
                  const SizedBox(height: 30),
                  _signUpButton(),
                ],
              ),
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

  Widget _usernameFormField() {
    return TextFormField(
      decoration: const InputDecoration(
        hintText: 'Username',
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
    );
  }

  Widget _emailFormField() {
    return TextFormField(
      decoration: const InputDecoration(
        hintText: 'Email',
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
    );
  }

  Widget _passwordFormField() {
    return TextFormField(
      obscureText: true,
      decoration: const InputDecoration(
        hintText: 'Password',
        border: OutlineInputBorder(),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      ),
    );
  }

  Widget _registerFormField() {
    return Form(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _usernameFormField(),
          const SizedBox(height: 15),
          _emailFormField(),
          const SizedBox(height: 15),
          _passwordFormField(),
          const SizedBox(height: 20),
          _loginPageLink(),
        ],
      ),
    );
  }

  Widget _loginPageLink() {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/login'),
      child: const Text(
        'Already have an account? Login',
        style: TextStyle(
          color: Color.fromARGB(158, 0, 0, 0),
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _signUpButton() {
    return MaterialButton(
      onPressed: () {},
      minWidth: double.infinity,
      height: 50,
      color: const Color.fromARGB(255, 225, 9, 9),
      child: const Text(
        'Sign Up',
        style: TextStyle(
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _HomePagestate();
  }
}

class _HomePagestate extends State<HomePage> {
  int _currentPage = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Finstagram',
          style: TextStyle(
            color: Color.fromARGB(255, 239, 7, 7),
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          GestureDetector(onTap: () {}, child: const Icon(Icons.add_a_photo)),
          Padding(
            padding: const EdgeInsets.only(left: 8.0, right: 8.0),
            child: GestureDetector(
              onTap: () {},
              child: const Icon(Icons.logout),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buttonNavBar(),
    );
  }
  Widget _buttonNavBar(){
    return BottomNavigationBar(
      currentIndex: _currentPage,
      onTap: (_index){
        setState(() {
          _currentPage = _index;
        });
      },
      items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home),label: 'Home'),
      BottomNavigationBarItem(icon: Icon(Icons.add_a_photo),label: 'Add Post'),
      BottomNavigationBarItem(icon: Icon(Icons.account_circle),label: 'Profile'),
    ]);
  }
}

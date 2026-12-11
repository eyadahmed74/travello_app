import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<String> icons = [
    'images/Home.png',
    'images/Cart.png',
    'images/Fav.png',
    'images/Account.png',
  ];

  Widget _navItem(int index) {
    final bool isSelected = selectedIndex == index;
    final Color color = isSelected
        ? const Color(0xffFF3951)
        : const Color(0xff9E9E9E);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Image.asset(icons[index], width: 60, height: 60, color: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: const SafeArea(child: SizedBox()),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.only(top: 10, bottom: 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xffEEEEEE))),
        ),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [_navItem(0), _navItem(1), _navItem(2), _navItem(3)],
          ),
        ),
      ),
    );
  }
}

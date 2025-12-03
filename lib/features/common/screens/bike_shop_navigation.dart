import 'package:bikeshop/core/constants/core_colors.dart';
import 'package:bikeshop/features/booking/screens/home_screen.dart';
import 'package:bikeshop/features/common/widgets/custom_bottom_navigation.dart';
import 'package:flutter/material.dart';


class BikeShopNavigationPage extends StatefulWidget {
  const BikeShopNavigationPage({super.key});

  @override
  State<BikeShopNavigationPage> createState() => _BikeShopNavigationPageState();
}

class _BikeShopNavigationPageState extends State<BikeShopNavigationPage> {
  int _currentIndex = 0;
  bool showCartBar = true;

  final List<Widget> _pages = const [HomeScreen(), HomeScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, 
      backgroundColor: Colors.transparent,
      body: _pages[_currentIndex],
      bottomNavigationBar: Container(
        color: CoreColors.transparent,
        child: CustomBottomNavBar()),
    );
  }
}

import 'package:bikeshop/core/constants/asset_path.dart';
import 'package:bikeshop/core/constants/core_colors.dart';
import 'package:bikeshop/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  int currentIndex = 0;

  final List<String> icons = [
    AssetPaths.electric,
    AssetPaths.map,
    AssetPaths.cart,
    AssetPaths.person,
    AssetPaths.doc,
  ];

  @override
  Widget build(BuildContext context) {
    final double screenWidth = context.screenWidth;
    final double screenHeight = context.screenHeight;

    final double slotWidth = screenWidth / icons.length;
    final double rectWidth = screenWidth * 0.23;
    final double rectHeight = screenWidth * 0.26;

    // Calculate the floating rectangle position for perfect fitt //do follow this 
    double leftPos = slotWidth * currentIndex + slotWidth / 2 - rectWidth / 2;
    // Clamp so it never goes out of the screen offff
    leftPos = leftPos.clamp(0.0, screenWidth - rectWidth);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Bottom nav background
        ClipPath(
          clipper: TopDiagonalClipper(),
          child: Container(
            width: screenWidth,
            height: screenHeight * 0.13,
            decoration: BoxDecoration(
             gradient: LinearGradient(
                    colors: [
                      CoreColors.deepBlue,
                      CoreColors.darkBlueGrey,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
              boxShadow: [
                BoxShadow(
                  color: CoreColors.black.withOpacity(0.25),
                  blurRadius: 8,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(icons.length, (index) {
                final bool isActive = index == currentIndex;
                return GestureDetector(
                  onTap: () => setState(() => currentIndex = index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeOut,
                    child: isActive
                        ? SizedBox(width: slotWidth * 0.6)
                        : SvgPicture.asset(
                            icons[index],
                            height: 24,
                            colorFilter: ColorFilter.mode(
                              CoreColors.lightGray,
                              BlendMode.srcIn,
                            ),
                          ),
                  ),
                );
              }),
            ),
          ),
        ),

        // Floating Active Icon
        AnimatedPositioned(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          bottom: screenHeight * 0.009,
          left: leftPos,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOut,
            width: rectWidth,
            height: rectHeight,
            child: Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                SvgPicture.asset(
                  AssetPaths.rectangleBottom,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  left: screenWidth * 0.06,
                  bottom: screenHeight * 0.075,
                  child: SvgPicture.asset(
                    icons[currentIndex],
                    width: screenWidth * 0.06,
                    height: screenWidth * 0.06,
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class TopDiagonalClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, size.height);
    path.lineTo(0, size.height * 0.25);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

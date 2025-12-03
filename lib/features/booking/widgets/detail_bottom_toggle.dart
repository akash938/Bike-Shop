import 'package:bikeshop/core/constants/core_colors.dart';
import 'package:bikeshop/core/extensions/context_extensions.dart';
import 'package:bikeshop/core/theme/custom_theme/text_theme.dart';
import 'package:bikeshop/features/booking/screens/data/models/products.dart';
import 'package:bikeshop/features/booking/screens/description_screen.dart';
import 'package:bikeshop/features/booking/screens/specification_screen.dart';
import 'package:flutter/material.dart';

class CustomTabNavigation extends StatefulWidget {
  final Product product;
  const CustomTabNavigation({super.key, required this.product});

  @override
  State<CustomTabNavigation> createState() => _CustomTabNavigationState();
}

class _CustomTabNavigationState extends State<CustomTabNavigation> {
  int selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;
    return Container(
      width: context.screenWidth,
      height: context.screenWidth * 0.25,
      decoration: BoxDecoration(
         gradient: LinearGradient(
                    colors: [
                      CoreColors.deepBlue,
                      CoreColors.darkBlueGrey,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        boxShadow: [
          BoxShadow(
            color: CoreColors.black.withOpacity(0.5),
            offset: const Offset(0, 6),
            blurRadius: 12,
          ),
        ],
      ),
      child: Padding(
        padding: context.padAllS,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildTabButton("Description", 0, textTheme),
            _buildTabButton("Specification", 1, textTheme),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(String text, int index, TextTheme textTheme) {
    final bool isSelected = selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => selectedIndex = index);
          if (index == 0) {
            // Navigate to DescriptionPage
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>  DescriptionScreen(product: widget.product,),
              ),
            );
          } else if (index == 1) {
            // Navigate to SpecificationPage
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SpecificationScreen(product: widget.product,),
              ),
            );
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          height: context.buttonHeight,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected ? CoreColors.deepBlue : CoreColors.darkBlueGrey,
            borderRadius: BorderRadius.circular(20),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: CoreColors.white.withOpacity(0.08),
                      offset: const Offset(-3, -3),
                      blurRadius: 5,
                    ),
                    BoxShadow(
                      color: CoreColors.black.withOpacity(0.6),
                      offset: const Offset(3, 3),
                      blurRadius: 6,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: CoreColors.black.withOpacity(0.7),
                      offset: const Offset(3, 3),
                      blurRadius: 6,
                    ),
                    BoxShadow(
                      color: CoreColors.white.withOpacity(0.05),
                      offset: const Offset(-3, -3),
                      blurRadius: 4,
                    ),
                  ],
          ),
          child: Center(
            child: Text(
              text,
              style: textTheme.bodyLarge?.copyWith(
                color: isSelected ? CoreColors.info : CoreColors.lightGray.withOpacity(.7),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

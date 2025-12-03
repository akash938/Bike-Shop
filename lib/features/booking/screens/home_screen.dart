import 'package:bikeshop/core/constants/asset_path.dart';
import 'package:bikeshop/core/constants/core_colors.dart';
import 'package:bikeshop/core/extensions/context_extensions.dart';
import 'package:bikeshop/core/theme/custom_theme/text_theme.dart';
import 'package:bikeshop/features/booking/screens/data/models/products.dart';
import 'package:bikeshop/features/booking/widgets/product_card.dart';
import 'package:bikeshop/features/booking/widgets/selectable_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Product> products = [
    Product('PEUGEOT - LR01', 'Road Bike', AssetPaths.electricBycycle, 1999.99,1),
    Product('SMITH - Trade', 'Road Helmet', AssetPaths.cobyHelmet, 120,1),
    Product('CANYON - V6', 'Road Bike', AssetPaths.robertBicycle, 2199.50,1),
    Product('GIRO - Aero', 'Road Helmet', AssetPaths.mikkelBycycle, 135.99,1),
  ];
  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;
    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: context.screenWidth,
            height: context.screenHeight,
            color: CoreColors.darkBlueGrey,
          ),
          Positioned(
            left: 0,
            right: 0,
            top: context.screenHeight * 0.15,
            child: Container(
              width: context.screenWidth,
              height: context.screenHeight,
              child: SvgPicture.asset(AssetPaths.triangleVector),
            ),
          ),

          Column(
            children: [
              SizedBox(height: context.screenHeight * 0.09),
              Padding(
                padding: context.padHorizontalM,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Choose Your Bike',
                      style: textTheme.titleLarge?.copyWith(
                        color: CoreColors.white,
                        fontSize: context.scaledFont(20),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            CoreColors.accentBlue,
                            CoreColors.indigoAccent,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Padding(
                        padding: context.padAllS,
                        child: SvgPicture.asset(AssetPaths.searchIcon),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  alignment: Alignment.center,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Background SVG 
                      SvgPicture.asset(
                        AssetPaths.blurRightcutBG,
                        fit: BoxFit.cover,
                        width: context.screenWidth,
                        height: context.screenHeight * 0.45,
                      ),

                      Stack(
                        children: [
                          // Background gradient
                          Positioned(
                            right: 0,
                            left: 0,
                            top: context.screenHeight * 0.055,
                            child: Image.asset(
                              AssetPaths.electricBycycle,
                              fit: BoxFit.contain,
                              height: context.screenHeight * 0.2,
                            ),
                          ),
                          //30% off
                          Positioned(
                            right: context.screenWidth * 0.65,
                            bottom: context.screenHeight * 0.1,
                            child: Text(
                              '30% Off',
                              style: textTheme.bodyLarge?.copyWith(
                                color: CoreColors.white.withOpacity(0.5),
                                fontSize: context.scaledFont(28),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: context.padHorizontalM,
                  child: ProductGrid(products: products),
                ),
              ),
            ],
          ),
          Positioned(
            left: 0,
            right: 0,
            top: context.screenHeight * 0.48,
            child: CategorySelector(),
          ),
        ],
      ),
    );
  }
}

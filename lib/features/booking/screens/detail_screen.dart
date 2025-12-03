import 'package:bikeshop/core/constants/asset_path.dart';
import 'package:bikeshop/core/constants/core_colors.dart';
import 'package:bikeshop/core/extensions/context_extensions.dart';
import 'package:bikeshop/core/theme/custom_theme/text_theme.dart';
import 'package:bikeshop/features/booking/screens/data/models/products.dart';
import 'package:bikeshop/features/booking/widgets/detail_bottom_toggle.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DetailScreen extends StatelessWidget {
   final Product products;
  const DetailScreen({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    final product = products;
    final textTheme = AppTextTheme.baseTextTheme;
    return Scaffold(
      extendBody: true,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: context.screenWidth,
            height: context.screenHeight,
            color: CoreColors.darkBlueGrey,
          ),
          Positioned(
            top: context.screenHeight * 0.009,
            left: context.screenWidth * 0.15,
            child: Container(
              width: context.screenWidth,
              height: context.screenHeight,
              child: SvgPicture.asset(
                AssetPaths.triangleVector,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Column(
            children: [
              SizedBox(height: context.screenHeight * 0.09),
              Padding(
                padding: context.padHorizontalM,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        height: context.spacingXL,
                        width: context.spacingXL,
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
                          child: SvgPicture.asset(
                            AssetPaths.arrowBack,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.topCenter,
                        child: Text(
                          textAlign: TextAlign.center,
                          product.name,
                          style: textTheme.titleLarge?.copyWith(
                            color: CoreColors.white,
                            fontSize: context.scaledFont(20),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.center,
                  child: Container(
                    height: context.screenHeight * 0.3,
                    width: context.screenWidth,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(product.image),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: CustomTabNavigation(product: product,),
    );
  }
}

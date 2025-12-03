import 'package:bikeshop/core/constants/asset_path.dart';
import 'package:bikeshop/core/constants/core_colors.dart';
import 'package:bikeshop/core/extensions/context_extensions.dart';
import 'package:bikeshop/core/theme/custom_theme/text_theme.dart';
import 'package:bikeshop/features/booking/screens/data/models/products.dart';
import 'package:bikeshop/features/booking/screens/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ProductGrid extends StatelessWidget {
  final List<Product> products;
  const ProductGrid({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;

    return GestureDetector(

      child: GridView.builder(
        shrinkWrap: true,
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
          childAspectRatio: 0.85,
        ),
        itemBuilder: (context, index) {
          final product = products[index];
          final column = index % 2;
          final offsetY = column == 1 ? -20.0 : 0.0;
      
          return Transform.translate(
            offset: Offset(0, offsetY),
            child: GestureDetector(
                onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailScreen( products: products[index],), 
                ),
              );
            },
              child: Container(
                decoration: BoxDecoration(
                  // color: CoreColors.electricBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Stack(
                  children: [
                    SvgPicture.asset(AssetPaths.productCard, width: double.infinity),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: context.spacingL),
                        Align(
                          alignment: Alignment.topCenter,
                          child: Image.asset(
                            product.image,
                            height: context.screenHeight * 0.09,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const Spacer(),
                        Padding(
                          padding: context.padAllM,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.type,
                                style: textTheme.labelLarge?.copyWith(
                                  color: CoreColors.white.withOpacity(0.6),
                                  fontSize: context.scaledFont(12),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                product.name,
                                style:  textTheme.bodyMedium?.copyWith(
                                  color: CoreColors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                '\$ ${product.price.toStringAsFixed(2)}',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: CoreColors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      top: 4,
                      right: 4,
                      child: IconButton(
                        icon:  Icon(Icons.favorite_border, color: CoreColors.white.withOpacity(0.5)),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
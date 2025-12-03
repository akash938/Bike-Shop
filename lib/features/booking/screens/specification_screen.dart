import 'package:bikeshop/core/constants/asset_path.dart';
import 'package:bikeshop/core/constants/core_colors.dart';
import 'package:bikeshop/core/extensions/context_extensions.dart';
import 'package:bikeshop/core/theme/custom_theme/text_theme.dart';
import 'package:bikeshop/features/booking/screens/cart_screen.dart';
import 'package:bikeshop/features/booking/screens/data/models/products.dart';
import 'package:bikeshop/features/booking/screens/provider/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class SpecificationScreen extends ConsumerStatefulWidget {
  final Product product;

  const SpecificationScreen({super.key, required this.product,});

  @override
  ConsumerState<SpecificationScreen> createState() => _SpecificationScreenState();
}

class _SpecificationScreenState extends ConsumerState<SpecificationScreen>
    with TickerProviderStateMixin {
  int selectedTab = 1;

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;
    return Scaffold(
      extendBody: true,
      backgroundColor: CoreColors.deepBlue,
      body: Stack(
        children: [
          Container(
            width: context.screenWidth,
            height: context.screenHeight,
            color: CoreColors.darkBlueGrey,
          ),
          Positioned(
            top: context.screenHeight * 0.009,
            left: context.screenWidth * 0.15,
            child: SvgPicture.asset(
              AssetPaths.triangleVector,
              fit: BoxFit.cover,
              width: context.screenWidth,
              height: context.screenHeight,
            ),
          ),
          Column(
            children: [
              SizedBox(height: context.screenHeight * 0.08),

              // Title Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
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
                            AssetPaths.arrowDown,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      widget.product.name,
                      style: GoogleFonts.poppins(
                        textStyle: textTheme.bodyLarge?.copyWith(
                          color: CoreColors.blueSky,
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Spacer(),
                    const SizedBox(width: 20),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Bike Image
              Center(
                child: SizedBox(
                  height: context.screenHeight * 0.3,
                  child: Image.asset(widget.product.image, fit: BoxFit.contain),
                ),
              ),

              const Spacer(),

              // Bottom rounded container
              Expanded(
                flex: 10,
                child: Container(
                  width: context.screenWidth,
                  padding: context.padAllM,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [CoreColors.deepBlue, CoreColors.darkBlueGrey],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(25),
                      topRight: Radius.circular(25),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: CoreColors.deepBlue,
                        blurRadius: 10,
                        offset: Offset(0, -2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Tabs
                      Row(
                        children: [
                          tabButton("Description", 0, textTheme),
                          const SizedBox(width: 10),
                          tabButton("Specification", 1, textTheme),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Animated Content
                      Expanded(
                        child: AnimatedSize(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                          child: SingleChildScrollView(
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              child: selectedTab == 0
                                  ? buildDescription()
                                  : buildSpecification(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),

      // Bottom Bar
      bottomNavigationBar: Container(
        width: context.screenWidth,
        height: context.screenWidth * 0.25,
        decoration: BoxDecoration(
          color: CoreColors.deepBlue,
          borderRadius: const BorderRadius.only(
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
          padding: context.padHorizontalM,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  '\$ ${widget.product.price}',
                  style: GoogleFonts.poppins(
                    textStyle: textTheme.bodyLarge?.copyWith(
                      color: CoreColors.blueSky,
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: LinearGradient(
                      colors: [CoreColors.accentBlue, CoreColors.indigoAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      
                     ref.read(cartProvider.notifier).addToCart(widget.product);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CartScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CoreColors.transparent,
                      shadowColor: CoreColors.transparent,
                      surfaceTintColor: CoreColors.transparent,
                    ),
                    child: Text(
                      "Add to Cart",
                      style: GoogleFonts.poppins(
                        textStyle: textTheme.bodyLarge?.copyWith(
                          color: CoreColors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Custom Tab Button
  Widget tabButton(String label, int index, TextTheme textTheme) {
    final isSelected = selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedTab = index),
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
              label,
              style: textTheme.bodyLarge?.copyWith(
                color: isSelected ? CoreColors.blueSky : Colors.grey.shade500,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Description Tab Content
  Widget buildDescription() {
    return Column(
      key: const ValueKey('desc'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.product.name,
          style: GoogleFonts.poppins(
            color: CoreColors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          "The LR01 uses the same design as the most iconic bikes from PEUGEOT Cycles’ 130-year history and combines it with agile, dynamic performance that's perfectly suited to navigating today's cities. As well as a lugged steel frame and iconic PEUGEOT black-and-white chequer design, this city bike also features a 16-speed Shimano Claris drivetrain.",
          style: GoogleFonts.poppins(
            color: CoreColors.lightGray,
            fontSize: 13.5,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  // Specification Tab Content
  Widget buildSpecification() {
    return Column(
      key: const ValueKey('spec'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Specifications",
          style: GoogleFonts.poppins(
            color: CoreColors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          "• Frame: Steel Lugged\n• Gearing: 16-speed Shimano Claris\n• Design: Classic Black & White Chequer\n• Usage: Urban Commuting\n• Wheel Size: 700c",
          style: GoogleFonts.poppins(
            color: CoreColors.lightGray,
            fontSize: 13.5,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

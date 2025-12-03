import 'package:bikeshop/core/constants/asset_path.dart';
import 'package:bikeshop/core/constants/core_colors.dart';
import 'package:bikeshop/core/extensions/context_extensions.dart';
import 'package:bikeshop/core/theme/custom_theme/text_theme.dart';
import 'package:bikeshop/features/booking/screens/provider/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:slide_to_act/slide_to_act.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = AppTextTheme.baseTextTheme;
    final cart = ref.watch(cartProvider);
    final cartNotifier = ref.read(cartProvider.notifier);

    return Scaffold(
      extendBody: true,
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: context.screenWidth,
            height: context.screenHeight / 2,
            color: CoreColors.darkBlueGrey,
          ),

          Positioned.fill(
            child: Column(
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
                            'My Shopping Cart',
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
                context.gapL,
                cart.isEmpty
                    ? const Center(child: Text('Your cart is empty'))
                    : Expanded(
                        child: SingleChildScrollView(
                          child: ListView.separated(
                            physics: NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            itemCount: cart.length,
                            itemBuilder: (context, index) {
                              final product = cart[index];
                              return Padding(
                                padding: context.padHorizontalM,
                                child: Container(
                                  height: context.screenHeight * 0.1,
                                  width: context.screenWidth,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        width: context.screenWidth * 0.2,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          color: CoreColors.white.withOpacity(
                                            .2,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Image.asset(
                                            product.image,
                                            width: context.screenWidth * 0.15,
                                            height: context.screenWidth * 0.15,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product.name,
                                            style: textTheme.bodyMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  color: CoreColors.white,
                                                ),
                                          ),
                                          Text(
                                            '\$ ${double.tryParse(product.price.toString().replaceAll(RegExp(r'[^0-9.]'), ''))?.toStringAsFixed(2) ?? product.price}',
                                            style: textTheme.bodyMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  color: CoreColors.white,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '',
                                            style: textTheme.bodyMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                  color: CoreColors.white,
                                                ),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              InkWell(
                                                onTap: () => cartNotifier
                                                    .addToCart(product),
                                                child: Container(
                                                  height:
                                                      context.screenWidth *
                                                      0.06,
                                                  width:
                                                      context.screenWidth *
                                                      0.06,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          5,
                                                        ),
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        CoreColors.blueSky,
                                                        CoreColors.blueSky,
                                                        CoreColors.indigoAccent,
                                                      ],
                                                      begin: Alignment.topLeft,
                                                      end:
                                                          Alignment.bottomRight,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        context.padHorizontalM *
                                                        0.2,
                                                    child: SvgPicture.asset(
                                                      AssetPaths.add,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Text(
                                                '${product.quantity}',
                                                style: textTheme.bodyMedium
                                                    ?.copyWith(
                                                      color: CoreColors.white,
                                                    ),
                                              ),
                                              const SizedBox(width: 8),
                                              InkWell(
                                                onTap: () => cartNotifier
                                                    .removeFromCart(product),
                                                child: Container(
                                                  height:
                                                      context.screenWidth *
                                                      0.06,
                                                  width:
                                                      context.screenWidth *
                                                      0.06,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          5,
                                                        ),
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        CoreColors.blueSky,
                                                        CoreColors.blueSky,
                                                        CoreColors.indigoAccent,
                                                      ],
                                                      begin: Alignment.topLeft,
                                                      end:
                                                          Alignment.bottomRight,
                                                    ),
                                                  ),
                                                  child: Padding(
                                                    padding:
                                                        context.padHorizontalM *
                                                        0.2,
                                                    child: SvgPicture.asset(
                                                      AssetPaths.remove,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                            // Divider between each item
                            separatorBuilder: (context, index) => Padding(
                              padding: context.padVerticalM,
                              child: Padding(
                                padding: context.padHorizontalM,
                                child: Divider(
                                  color: CoreColors.lightGray,
                                  thickness: 0.5,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        width: context.screenWidth,
        height: context.screenHeight / 2,
        decoration: BoxDecoration(
          color: CoreColors.darkBlueGrey,
          boxShadow: [
            BoxShadow(
              color: CoreColors.black.withOpacity(0.5),
              offset: const Offset(0, 6),
              blurRadius: 12,
            ),
          ],
        ),
        child: Padding(
          padding: context.padAllM,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: CoreColors.deepBlue,
                  borderRadius: BorderRadius.circular(8),
                ),

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Theme(
                        data: Theme.of(context).copyWith(
                          textSelectionTheme: TextSelectionThemeData(
                            cursorColor: CoreColors.accentBlue, 
                            selectionColor: CoreColors.accentBlue.withOpacity(
                              0.3,
                            ), 
                            selectionHandleColor: CoreColors
                                .accentBlue,
                          ),
                        ),
                        child: TextFormField(
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: CoreColors.white,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Enter ',
                            hintStyle: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: CoreColors.white.withOpacity(.7),
                            ),
                            filled: true,
                            fillColor: CoreColors.deepBlue,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 0,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        gradient: LinearGradient(
                          colors: [
                            CoreColors.accentBlue,
                            CoreColors.indigoAccent,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) => CartScreen(),
                          //   ),
                          // );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CoreColors.transparent,
                          shadowColor: CoreColors.transparent,
                          surfaceTintColor: CoreColors.transparent,
                        ),
                        child: Padding(
                          padding: context.padHorizontalM,
                          child: Text(
                            "Apply",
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
              Text(
                'Your bag qualifies for free shipping',
                style: textTheme.bodyMedium?.copyWith(color: CoreColors.white),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Subtotal:',
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: CoreColors.white,
                    ),
                  ),
                  Text(
                    '\$ 123.345',
                    style: textTheme.bodyMedium?.copyWith(
                      color: CoreColors.white,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Delivery Fee:',
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: CoreColors.white,
                    ),
                  ),
                  Text(
                    '\$ 0',
                    style: textTheme.bodyMedium?.copyWith(
                      color: CoreColors.white,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Discount:',
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: CoreColors.white,
                    ),
                  ),
                  Text(
                    '30%',
                    style: textTheme.bodyMedium?.copyWith(
                      color: CoreColors.white,
                    ),
                  ),
                ],
              ),
              context.gapS,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total:',
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: context.scaledFont(15),
                      color: CoreColors.white,
                    ),
                  ),
                  Text(
                    '\$ ${cartNotifier.totalPrice.toStringAsFixed(2)}',
                    style: textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: context.scaledFont(15),
                      color: CoreColors.blueSky,
                    ),
                  ),
                ],
              ),
              context.gapM,

              Builder(
                builder: (context) {
                  return SizedBox(
                    width: context.screenWidth * .55,
                    child: SlideAction(
                      height: context.screenHeight * 0.06,
                      outerColor: CoreColors.deepBlue,
                      innerColor: CoreColors.transparent,
                      borderRadius: 12,
                      elevation: 4,
                      text: "Checkout",
                      textStyle: GoogleFonts.poppins(
                        textStyle: textTheme.bodyLarge?.copyWith(
                          color: CoreColors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      sliderButtonIcon: Container(
                        height: context.screenHeight * 0.06,
                        width: context.screenHeight * 0.06,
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
                      submittedIcon: Icon(
                        Icons.check,
                        color: CoreColors.success,
                      ),
                      onSubmit: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Checkout Successful!",
                              style: textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: CoreColors.success,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

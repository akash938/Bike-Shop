import 'package:bikeshop/core/constants/asset_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgDebugPage extends StatelessWidget {
  const SvgDebugPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          children: [
            Image.asset(
              'assets/images/electricBicycle.png',
              width: 200,
              height: 200,
              fit: BoxFit.contain,
            ),
            SvgPicture.asset(
              AssetPaths.helmet,
              width: 200,
              height: 200,
              fit: BoxFit.contain,
            ),
            SvgPicture.asset(
              AssetPaths.rectangleBottom,
              width: 200,
              height: 200,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}

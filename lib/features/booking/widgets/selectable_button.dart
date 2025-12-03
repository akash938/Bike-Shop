import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:bikeshop/core/constants/asset_path.dart';
import 'package:bikeshop/core/constants/core_colors.dart';
import 'package:bikeshop/core/extensions/context_extensions.dart';
import 'package:bikeshop/core/theme/custom_theme/text_theme.dart';

class CategorySelector extends StatefulWidget {
  const CategorySelector({super.key});

  @override
  State<CategorySelector> createState() => _CategorySelectorState();
}

class _CategorySelectorState extends State<CategorySelector> {
  int selectedIndex = 0;

  final List<_Category> categories = const [
    _Category( icon: AssetPaths.All),
    _Category( icon: AssetPaths.electric),
    _Category( icon: AssetPaths.road),
    _Category( icon: AssetPaths.mountain),
    _Category( icon: AssetPaths.helmet),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = AppTextTheme.baseTextTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(categories.length, (index) {
        final category = categories[index];
        final isSelected = selectedIndex == index;
        final offsetY = 20 - (index * 10);

        return Transform.translate(
          offset: Offset(0, offsetY.toDouble()),
          child: _SelectableCategoryButton(
            imagePath: category.icon,
            isSelected: isSelected,
            onTap: () => setState(() => selectedIndex = index),
            textTheme: textTheme,
          ),
        );
      }),
    );
  }
}

class _Category {
  final String icon;
  const _Category({ required this.icon});
}

class _SelectableCategoryButton extends StatelessWidget {
  final String imagePath;
  final bool isSelected;
  final VoidCallback onTap;
  final TextTheme textTheme;

  const _SelectableCategoryButton({
    required this.imagePath,
    required this.isSelected,
    required this.onTap,
    required this.textTheme,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: context.padHorizontalM * 0.35,
        height: context.spacingL * 2,
        width: context.spacingL * 2,
        decoration: BoxDecoration(
          color: CoreColors.info,
          gradient: isSelected
              ? LinearGradient(
                  colors: [CoreColors.accentBlue, CoreColors.indigoAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : const LinearGradient(
                  colors: [CoreColors.transparent, CoreColors.transparent],
                ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            if (isSelected)
              BoxShadow(
                color: CoreColors.indigoAccent.withOpacity(0.4),
                blurRadius: 8,
                offset: const Offset(0, 4),
              )
            else
              BoxShadow(color: CoreColors.black.withOpacity(0.3)),
          ],
        ),
        child: Padding(
          padding: context.padAllS * 1.4,
          child: Center(
            child:SvgPicture.asset(
                    imagePath,
                    fit: BoxFit.contain,
                  ),
          ),
        ),
      ),
    );
  }
}

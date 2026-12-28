import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shopping_app/core/theme/app_colors.dart';

class TextFormFieldSearchWidget extends StatelessWidget {
  const TextFormFieldSearchWidget({super.key, required this.onTap});
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: .infinity,
      height: 48,
      child: TextFormField(
        textAlignVertical: TextAlignVertical.center,
        style: const TextStyle(
          color: AppColors.black,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          fontFamily: 'Inter',
        ),
        decoration: InputDecoration(
          hintText: 'Search for your products',
          hintStyle: const TextStyle(
            color: AppColors.searchBarTextColor,
            fontSize: 14,
            fontWeight: FontWeight.w400,
            fontFamily: 'Inter',
          ),

          prefixIcon: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: InkWell(
              onTap: onTap,
              child: SvgPicture.asset(
                'assets/icons/search.svg',
                width: 24,
                height: 24,
              ),
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.black),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.black),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.black),
          ),
        ),
        keyboardType: TextInputType.text,
      ),
    );
  }
}

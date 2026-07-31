import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_text_styles.dart';

class AuthButton extends StatelessWidget {
  final String title;
<<<<<<< HEAD
  final VoidCallback? onPressed;
=======
  final VoidCallback onPressed;
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

  const AuthButton({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: Text(
          title,
          style: AppTextStyles.button,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.textInputType,
    this.isPassword = false,
    required this.controller,
    this.validator,
    this.onChange,
    this.maxLines = 1,
    this.prefixIcon,
    this.readOnly = false,
    this.onSubmit,
    this.onTap,
  });

  final String hintText;
  final bool readOnly;
  final IconData? prefixIcon;
  final TextInputType? textInputType;
  final bool isPassword;
  final TextEditingController? controller;
  final int maxLines;
  final String? Function(String?)? validator;
  final void Function()? onTap;
  final ValueChanged<String>? onChange;
  final ValueChanged<String>? onSubmit;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool isHidden = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // تعريف الألوان بشكل احترافي
    final primaryColor = theme.colorScheme.primary;
    final fillColor = isDark ? const Color(0xff122134) : const Color(0xfff5f7fa);
    final hintColor = isDark ? Colors.white54 : Colors.black38;

    return TextFormField(
      onTap: widget.onTap,
      readOnly: widget.readOnly,
      maxLines: widget.maxLines,
      onChanged: widget.onChange,
      onFieldSubmitted: widget.onSubmit,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      controller: widget.controller,
      validator: widget.validator,
      obscureText: widget.isPassword ? isHidden : false,
      keyboardType: widget.textInputType,
      cursorColor: primaryColor,
      style: TextStyle(
        fontSize: 15,
        color: widget.readOnly ? Colors.grey : (isDark ? Colors.white : Colors.black87),
      ),
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: TextStyle(color: hintColor, fontSize: 14),
        filled: true,
        fillColor: fillColor,

        // الأيقونة الأمامية
        prefixIcon: widget.prefixIcon != null
            ? Icon(widget.prefixIcon, color: primaryColor, size: 22)
            : null,

        // أيقونة كلمة المرور
        suffixIcon: widget.isPassword
            ? IconButton(
          icon: Icon(
            isHidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            color: hintColor,
            size: 20,
          ),
          onPressed: () => setState(() => isHidden = !isHidden),
        )
            : null,

        // تصميم الحدود (Borders)
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.transparent),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryColor, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.colorScheme.error, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: theme.colorScheme.error, width: 1.5),
        ),
      ),
    );
  }
}
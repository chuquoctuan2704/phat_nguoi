import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:phat_nguoi/core/resources/app_border_radius.dart';
import 'package:phat_nguoi/core/resources/app_color.dart';
import 'package:phat_nguoi/core/resources/app_edge_insets.dart';
import 'package:phat_nguoi/core/resources/app_text_style.dart';

class TextFieldWidget extends StatelessWidget {
  const TextFieldWidget({
    Key? key,
    this.title,
    this.formKey,
    this.textEditingController,
    this.focusNode,
    this.textStyle,
    this.titleStyle,
    required this.hintText,
    this.labelText,
    this.minLength = 0,
    this.maxLength,
    this.minLines = 1,
    this.maxLines = 1,
    this.filled = true,
    this.fillColor = AppColor.colorWhite,
    this.errorText,
    this.onChanged,
    this.onFieldSubmitted,
    this.validator,
    this.validateMoneyTextField = false,
    this.onSaved,
    this.border,
    this.enabledBorder,
    this.focusedBorder,
    this.errorBorder,
    this.textInputAction,
    this.keyboardType,
    this.suffix,
    this.suffixIcon,
    this.prefixIcon,
    this.prefixIconConstraints,
    this.validate,
    this.contentPadding,
    this.suffixIconConstraints,
    this.inputFormatters,
    this.isRequired = false,
    this.isShowIcon = false,
    this.onTapQuestionIcon,
    this.onTap,
    this.textCapitalization = TextCapitalization.none,
    this.readOnly = false,
    this.enableInteractiveSelection,
    this.clearPadding = false,
    this.obscureText = false,
    this.borderRadius = AppBorderRadius.circular16,
    this.textAlign = TextAlign.start,
  }) : super(key: key);

  final GlobalKey<FormState>? formKey;
  final String? title;
  final TextEditingController? textEditingController;
  final FocusNode? focusNode;
  final TextStyle? textStyle;
  final TextStyle? titleStyle;
  final String hintText;
  final String? labelText;
  final int minLength;
  final int? maxLength;
  final int minLines;
  final int maxLines;
  final bool filled;
  final Color fillColor;
  final String? errorText;
  final Function(String? value)? onChanged;
  final Function(String? value)? onFieldSubmitted;
  final String? Function(String?)? validator;
  final bool validateMoneyTextField;
  final Function(String? value)? onSaved;
  final InputBorder? border;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? errorBorder;
  final TextInputAction? textInputAction;
  final TextInputType? keyboardType;
  final Widget? suffix;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final BoxConstraints? prefixIconConstraints;
  final RxBool? validate;
  final EdgeInsetsGeometry? contentPadding;
  final BoxConstraints? suffixIconConstraints;
  final List<TextInputFormatter>? inputFormatters;
  final bool isRequired;
  final bool isShowIcon;
  final VoidCallback? onTapQuestionIcon;
  final VoidCallback? onTap;
  final TextCapitalization textCapitalization;
  final bool readOnly;
  final bool? enableInteractiveSelection;
  final bool clearPadding;
  final bool obscureText;
  final BorderRadius borderRadius;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Row(
            children: [
              Text(
                title!,
                style: titleStyle ??
                    AppTextStyle.textStyle14.copyWith(
                      color: AppColor.color0E1214,
                      fontWeight: FontWeight.w500,
                    ),
              ),
              if (isRequired)
                Text(
                  " *",
                  style: AppTextStyle.textStyle16.copyWith(
                    color: AppColor.colorFE302D,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              if (isShowIcon)
                Row(
                  children: [
                    const SizedBox(width: 4),
                    InkWell(
                      onTap: onTapQuestionIcon,
                      child: const Icon(Icons.question_mark, size: 16),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        Form(
          key: formKey,
          child: TextFormField(
            textAlign: textAlign,
            onTap: onTap,
            focusNode: focusNode,
            controller: textEditingController,
            maxLines: maxLines,
            minLines: minLines,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            onChanged: onChanged,
            onFieldSubmitted: onFieldSubmitted,
            textCapitalization: textCapitalization,
            onSaved: onSaved,
            validator: validator,
            maxLength: maxLength,
            inputFormatters: inputFormatters,
            readOnly: readOnly,
            enableInteractiveSelection: enableInteractiveSelection,
            style: textStyle ??
                AppTextStyle.textStyle14.copyWith(
                  color: AppColor.colorBlack,
                  fontWeight: FontWeight.w400,
                ),
            obscureText: obscureText,
            cursorColor: AppColor.colorBlack,
            decoration: InputDecoration(
              hintText: hintText,
              labelText: labelText,
              labelStyle: AppTextStyle.textStyle14.copyWith(
                color: AppColor.color383737,
              ),
              focusedBorder: focusedBorder ??
                  OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: BorderSide(
                      color: readOnly
                          ? AppColor.transparent
                          : AppColor.colorEEEEEE,
                      width: 2,
                    ),
                  ),
              filled: filled,
              fillColor: fillColor,
              errorText: errorText,
              errorMaxLines: 3,
              counterText: '',
              border: border ??
                  OutlineInputBorder(
                    borderRadius: borderRadius,
                  ),
              enabledBorder: enabledBorder ??
                  OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: const BorderSide(
                      color: AppColor.colorEEEEEE,
                    ),
                  ),
              errorBorder: errorBorder ??
                  OutlineInputBorder(
                    borderRadius: borderRadius,
                    borderSide: const BorderSide(
                      color: AppColor.colorDC3131,
                    ),
                  ),
              errorStyle: AppTextStyle.textStyle12.copyWith(
                color: AppColor.colorDC3131,
              ),
              suffix: suffix,
              suffixIcon: Padding(
                padding: suffixIcon != null
                    ? AppEdgeInsets.right16
                    : AppEdgeInsets.right0,
                child: suffixIcon ??
                    (!clearPadding
                        ? const SizedBox(width: 16)
                        : const SizedBox(width: 0)),
              ),
              suffixIconConstraints:
                  const BoxConstraints(maxWidth: 50, maxHeight: 30),
              prefixIcon: prefixIcon ?? const SizedBox(width: 16),
              prefixIconConstraints: prefixIconConstraints ??
                  const BoxConstraints(maxWidth: 16, maxHeight: 0),
            ),
          ),
        ),
      ],
    );
  }
}

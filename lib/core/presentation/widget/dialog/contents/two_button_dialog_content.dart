import 'package:flutter/material.dart';
import 'package:phat_nguoi/core/resources/app_color.dart';
import 'package:phat_nguoi/core/resources/app_text_style.dart';

class TwoButtonDialogContent extends StatelessWidget {
  const TwoButtonDialogContent({
    Key? key,
    required this.child,
    required this.titleLeft,
    required this.titleRight,
    required this.onClickLeft,
    required this.onClickRight,
  }) : super(key: key);
  final Widget child;
  final String titleLeft;
  final String titleRight;
  final VoidCallback onClickLeft;
  final VoidCallback onClickRight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 25, 8, 11),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          child,
          const Divider(),
          IntrinsicHeight(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: onClickLeft,
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(
                        titleLeft,
                        textAlign: TextAlign.center,
                        style: AppTextStyle.textStyle14.copyWith(
                          color: Colors.black,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30, child: VerticalDivider()),
                Expanded(
                  child: GestureDetector(
                    onTap: onClickRight,
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(
                        titleRight,
                        textAlign: TextAlign.center,
                        style: AppTextStyle.textStyle14.copyWith(
                          color: AppColor.colorDD1327,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

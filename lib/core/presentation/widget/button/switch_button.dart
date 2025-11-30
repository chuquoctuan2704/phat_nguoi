import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:phat_nguoi/core/resources/app_color.dart';

class AppSwitchButton extends StatelessWidget {
  const AppSwitchButton({
    Key? key,
    required this.enable,
    required this.leading,
    required this.onChanged,
  }) : super(key: key);

  final bool enable;
  final Widget leading;
  final Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(
        vertical: 20,
        horizontal: 22,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          leading,
          const Spacer(),
          CupertinoSwitch(
            activeColor: AppColor.colorDD1327,
            value: enable,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

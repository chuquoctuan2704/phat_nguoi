import 'package:phat_nguoi/core/presentation/widget/app_bar_widget.dart';
import 'package:phat_nguoi/core/presentation/widget/button/app_button_primary.dart';
import 'package:phat_nguoi/core/presentation/widget/button/button_custom.dart';
import 'package:phat_nguoi/core/presentation/widget/text_field/text_field_widget/text_field_widget.dart';
import 'package:phat_nguoi/core/resources/app_border_radius.dart';
import 'package:phat_nguoi/core/resources/app_color.dart';
import 'package:phat_nguoi/core/resources/app_edge_insets.dart';
import 'package:phat_nguoi/core/resources/app_text_style.dart';
import 'package:phat_nguoi/core/resources/asset_paths/image_paths.dart';
import 'package:phat_nguoi/core/resources/constant/vehicle_enum.dart';
import 'package:phat_nguoi/features/home/presentation/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:phat_nguoi/core/presentation/base_view.dart';
import 'package:get/get.dart' hide Trans;

class HomeView extends BaseView<HomeController> {
  const HomeView({super.key});

  @override
  Widget appBody(BuildContext context) {
    return Container(
      color: AppColor.background,
      child: ListView(
        children: [
          const SizedBox(height: 30),
          Obx(() {
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                selectBox(
                  image: ImagePaths.checkOTo,
                  vehicleEnum: VehicleEnum.car,
                ),
                selectBox(
                  image: ImagePaths.checkXeMay,
                  vehicleEnum: VehicleEnum.bicycle,
                ),
                selectBox(
                  image: ImagePaths.checkXeMayDien,
                  vehicleEnum: VehicleEnum.electricBicycle,
                ),
              ],
            );
          }),
          const SizedBox(height: 30),
          Padding(
            padding: AppEdgeInsets.horizontal16,
            child: TextFieldWidget(
              hintText: 'Nhập biển số xe',
              textAlign: TextAlign.center,
              textStyle: AppTextStyle.textStyle20,
              clearPadding: true,
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              "Ví dụ: 30A88888",
              style: AppTextStyle.textStyle14.copyWith(
                color: AppColor.colorAFAFAF,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: AppEdgeInsets.horizontal16,
            child: Text(
              "Thông tin chính xác từ Nguồn Cổng Thông Tin Điện Tử Cục Cảnh Sát Giao Thông",
              style: AppTextStyle.textStyle14.copyWith(
                color: AppColor.colorWhite,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: AppEdgeInsets.horizontal16,
            child: AppButtonPrimary(
              title: 'Tra cứu phạt nguội',
              borderRadius: AppBorderRadius.circular16,
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }

  @override
  PreferredSizeWidget? appBar(BuildContext context) {
    return const AppBarWidget(title: 'Kiểm tra phạt nguội');
  }

  Widget selectBox({required String image, required VehicleEnum vehicleEnum}) {
    final size = Get.width / 3.5;
    return ButtonCustom(
      onPress: () {
        controller.selected.value = vehicleEnum;
      },
      child: Stack(
        children: [
          Container(
            width: size,
            height: size,
            padding: AppEdgeInsets.all4,
            margin: AppEdgeInsets.all4,
            decoration: BoxDecoration(
              color: AppColor.background,
              border: Border.all(
                color: controller.selected.value == vehicleEnum
                    ? AppColor.colorBorder
                    : AppColor.transparent,
              ),
              borderRadius: AppBorderRadius.circular8,
            ),
            child: ClipRRect(
              borderRadius: AppBorderRadius.circular8,
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                width: size,
                height: size,
              ),
            ),
          ),
          controller.selected.value == vehicleEnum
              ? Container(
                  padding: AppEdgeInsets.all4,
                  height: size / 4,
                  width: size / 4,
                  decoration: BoxDecoration(
                      color: AppColor.colorBackgroundChecked,
                      borderRadius: AppBorderRadius.circular999,
                      border: Border.all(
                        color: AppColor.colorBorderChecked,
                      )),
                  child: Center(
                    child: Text(
                      '✓',
                      style: AppTextStyle.textStyle16.copyWith(
                        color: AppColor.colorWhite,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}

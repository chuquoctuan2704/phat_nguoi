
import 'package:phat_nguoi/main/domain/routes/app/app_routes.dart';
import 'package:phat_nguoi/main/domain/routes/route_navigation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppDrawer extends StatelessWidget {
  AppDrawer({super.key});

  final route = Get.currentRoute;
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'Check phạt nguội',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          ListTile(
            selected: route == AppRoutes.home,
            title: const Text('Home'),
            onTap: () {
              // Xử lý khi người dùng chọn mục 1
              popBack();
            },
          ),
          ListTile(
            selected: route == AppRoutes.news,
            title: const Text('Danh sách tin tức'),
            onTap: () {
              // Xử lý khi người dùng chọn mục 2
            },
          ),
          ListTile(
            selected: route == AppRoutes.info,
            title: const Text('Thông tin mức phạt'),
            onTap: () {
              // Xử lý khi người dùng chọn mục 2
            },
          ),
          ListTile(
            selected: route == AppRoutes.faq,
            title: const Text('FAQ'),
            onTap: () {
              // Xử lý khi người dùng chọn mục 2
            },
          ),
        ],
      ),
    );
  }
}

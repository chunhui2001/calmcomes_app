import 'package:flutter/material.dart';

class Navigate {
  static void pop(
      BuildContext context,
      String? routeName,
      Widget? screen
      ) {

    // if (Scaffold.of(context).isDrawerOpen) {
    //   logger().i("31");
    //   // Close the drawer if it is open
    //   Navigator.of(context).pop();
    //   Scaffold.of(context).closeDrawer();
    //   // return; // Exit the method after closing the drawer
    // } else {
    //   logger().i("3111");
    //   Navigator.of(context).pop(); // ✅ 返回上一个页面
    //
    // }
    if (routeName != null && screen != null) {
      Navigate.push(context, routeName, screen, reverse: true);
    } else if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(); // ✅ 返回上一个页面
    }
  }

  static void pushReplacement(
      BuildContext context,
      String routeName,
      Widget screen, {
        Function? f,
      }) {
    Navigator.of(context)
        .pushReplacement(
      PageRouteBuilder(
        settings: RouteSettings(name: routeName), // 设置路由名称
        pageBuilder: (context, animation, secondaryAnimation) => screen,
        transitionDuration: Duration.zero,
        transitionsBuilder: (
            context,
            animation,
            secondaryAnimation,
            child,
            ) {
          return child;
        },
      ),
    )
        .then((_) {
      if (f != null) {
        f();
      }
    });
  }

  static void pushReplacement2(
      BuildContext context,
      String routeName,
      Widget screen, {
        Function? f,
        bool opaque= true,
      }) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        opaque: opaque, // false: ✅ 让 `Navigator` 正确管理返回堆栈
        settings: RouteSettings(name: routeName), // 设置路由名称
        pageBuilder: (context, animation, secondaryAnimation) => screen,
        transitionDuration: const Duration(milliseconds: 300), // 动画时长
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          // 反向滑动动画
          const begin = Offset(-1.0, 0.0); // 从左侧开始 (反向)
          const end = Offset.zero; // 结束在中心
          const curve = Curves.easeInOut; // 平滑曲线

          final tween = Tween<Offset>(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween), // 绑定动画
            child: child,
          );
        },
      ),
    );
  }

  static void push(
      BuildContext context,
      String routeName,
      Widget screen, {
        Function? f,
        bool reverse = false // 反向滑动动画
      }) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false, // false: ✅ 让 `Navigator` 正确管理返回堆栈
        settings: RouteSettings(name: routeName), // 设置路由名称
        pageBuilder: (context, animation, secondaryAnimation) => screen,
        transitionDuration: const Duration(milliseconds: 300), // 动画时长
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var begin = Offset(reverse ? -1.0 : 1, 0.0);
          var end = Offset.zero; // 结束在中心
          var curve = Curves.easeInOut; // 平滑曲线

          final tween = Tween<Offset>(
            begin: begin,
            end: end,
          ).chain(CurveTween(curve: curve));

          return SlideTransition(
            position: animation.drive(tween), // 绑定动画
            child: child,
          );
        },
      ),
    );
  }

  static void push2(
      BuildContext context,
      String routeName,
      Widget screen
      ) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false, // false: ✅ 让 `Navigator` 正确管理返回堆栈
        settings: RouteSettings(name: routeName), // 设置路由名称
        pageBuilder: (context, animation, secondaryAnimation) => screen,
      ),
    );
  }
}

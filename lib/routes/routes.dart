import 'package:get/get.dart';
import 'package:propadya_app/features/auth/screens/login_screen.dart';
import 'package:propadya_app/features/auth/screens/register_screen.dart';
import 'package:propadya_app/features/home/screens/home_screen.dart';
import 'package:propadya_app/features/product/screen/product_screen.dart';
import 'package:propadya_app/routes/routes_name.dart';

class AppRoutes {
  static appRoutes() => [


    GetPage(
      name: RoutesName.login,
      page: () => const LoginScreen(),
    ),

    GetPage(
      name: RoutesName.register,
      page: () => const RegisterScreen(),
    ),

    GetPage(
      name: RoutesName.home,
      page: () => const HomeScreen(),
    ),

    GetPage(
      name: RoutesName.product,
      page: () => const ProductScreen(),
    ),




  ];
}

import 'package:get/get.dart';
import 'package:propadya_app/data/api/api_checker.dart';
import 'package:propadya_app/features/auth/repository/auth_repository.dart';

class AuthController extends GetxController implements GetxService {
  final AuthRepository authRepository;
  AuthController({required this.authRepository});


}
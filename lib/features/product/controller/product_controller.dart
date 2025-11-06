


import 'package:get/get.dart';
import 'package:propadya_app/features/home/repository/home_repository.dart';
import 'package:propadya_app/features/product/repository/product_repository.dart';

class ProductController extends GetxController implements GetxService {
  final ProductRepository productRepository;

  ProductController({required this.productRepository});

}
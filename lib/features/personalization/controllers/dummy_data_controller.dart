import 'package:get/get.dart';
import 'package:t_store/data/repositories/banners/banners_repository.dart';
import 'package:t_store/data/repositories/categories/category_repository.dart';
import 'package:t_store/data/repositories/products/product_repository.dart';
import 'package:t_store/data/services/dummy_data.dart';
import 'package:t_store/utils/helpers/loaders.dart';

class DummyDataController extends GetxController {
  static DummyDataController get instance => Get.find();

  final isLoading = false.obs;
  final _categoryRepository = Get.put(CategoryRepository());
  final _bannerRepository = Get.put(BannerRepository());
  final _productRepository = Get.put(ProductRepository());

  /// Upload Banners
  Future<void> uploadBanners() async {
    try {
      isLoading.value = true;
      await _bannerRepository.uploadDummyData(TDummyData.banners);
      TLoaders.successSnackBar(title: 'Success', message: 'Banners Uploaded Successfully');
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// Upload Categories
  Future<void> uploadCategories() async {
    try {
      isLoading.value = true;
      await _categoryRepository.uploadDummyData(TDummyData.categories);
      TLoaders.successSnackBar(title: 'Success', message: 'Categories Uploaded Successfully');
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// Upload Products
  Future<void> uploadProducts() async {
    try {
      isLoading.value = true;
      await _productRepository.uploadDummyData(TDummyData.products);
      TLoaders.successSnackBar(title: 'Success', message: 'Products Uploaded Successfully');
    } catch (e) {
      TLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}

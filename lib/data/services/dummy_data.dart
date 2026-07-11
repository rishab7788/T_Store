
import 'package:t_store/features/shop/models/banner_model.dart';
import 'package:t_store/features/shop/models/brand_model.dart';
import 'package:t_store/features/shop/models/category_model.dart';
import 'package:t_store/features/shop/models/product_attributes_model.dart';
import 'package:t_store/features/shop/models/product_model.dart';
import 'package:t_store/features/shop/models/product_variation_model.dart';
import 'package:t_store/routes/routes.dart';
import 'package:t_store/utils/constraints/image_strings.dart';

class TDummyData {
  /// -- list of all banners
  static final List<BannerModel> banners = [
    BannerModel(imageUrl: TImages.promoBanner1, active: false, targetScreen: TRoutes.order),
    BannerModel(imageUrl: TImages.promoBanner2, active: true, targetScreen: TRoutes.cart),
    BannerModel(imageUrl: TImages.promoBanner3, active: true, targetScreen: TRoutes.favorites),
    BannerModel(imageUrl: TImages.promoBanner4, active: true, targetScreen: TRoutes.search),
    BannerModel(imageUrl: TImages.promoBanner5, active: true, targetScreen: TRoutes.settings),
    BannerModel(imageUrl: TImages.promoBanner6, active: true, targetScreen: TRoutes.userAddress),
    BannerModel(imageUrl: TImages.promoBanner8, active: true, targetScreen: TRoutes.checkout),
  ];

  ///-- list of all categories
  static final List<CategoryModel> categories = [
    CategoryModel(id: '1', image: TImages.sportIcon, name: 'Sports', isFeatured: true),
    CategoryModel(id: '5', image: TImages.furnitureIcon, name: 'Furniture', isFeatured: true),
    CategoryModel(id: '2', image: TImages.smartphoneIcon, name: 'Electronics', isFeatured: true),
    CategoryModel(id: '3', image: TImages.clothIcon, name: 'Clothes', isFeatured: true),
    CategoryModel(id: '4', image: TImages.animalIcon, name: 'Animals', isFeatured: true),
    CategoryModel(id: '6', image: TImages.shoeIcon, name: 'Shoes', isFeatured: true),
    CategoryModel(id: '7', image: TImages.cosmeticsIcon, name: 'Cosmetics', isFeatured: true),
    CategoryModel(id: '14', image: TImages.jewelryIcon, name: 'Jewelry', isFeatured: true),

    //sub categories
    CategoryModel(id: '8', image: TImages.sportIcon, name: 'Sports Shoes', parentId: '1', isFeatured: false),
    CategoryModel(id: '9', image: TImages.sportIcon, name: 'Track Suits', parentId: '1', isFeatured: false),
    CategoryModel(id: '10', image: TImages.sportIcon, name: 'Sports Equipment', parentId: '1', isFeatured: false),

    //furniture
    CategoryModel(id: '11', image: TImages.furnitureIcon, name: 'Bedroom Furniture', parentId: '5', isFeatured: false),
    CategoryModel(id: '12', image: TImages.furnitureIcon, name: 'Kitchen Furniture', parentId: '5', isFeatured: false),
    CategoryModel(id: '13', image: TImages.furnitureIcon, name: 'Office Furniture', parentId: '5', isFeatured: false),

    //electronics
    CategoryModel(id: '14', image: TImages.smartphoneIcon, name: 'Laptop', parentId: '2', isFeatured: false),
    CategoryModel(id: '15', image: TImages.smartphoneIcon, name: 'mobile', parentId: '2', isFeatured: false),

    CategoryModel(id: '16', image: TImages.clothIcon, name: 'Clothes', parentId: '3', isFeatured: false),
  ];

  ///-- List of all Products
  static final List<ProductModel> products = [
    ProductModel(
      id: '001',
      title: 'Green Nike sports shoe',
      stock: 15,
      price: 135,
      isFeatured: true,
      thumbnail: TImages.productImage1,
      description: 'Green Nike sports shoe',
      brand: BrandModel(id: '1', image: TImages.nikeLogo, name: 'Nike', isFeatured: true, productsCount: 265),
      images: [TImages.productImage1, TImages.productImage23, TImages.productImage21, TImages.productImage9],
      salePrice: 30,
      sku: 'ABR4568',
      categoryId: '1',
      productAttributes: [
        ProductAttributeModel(name: 'Color', values: ['Green', 'Black', 'Red']),
        ProductAttributeModel(name: 'Size', values: ['EU 30', 'EU 32', 'EU 34']),
      ],
      productVariations: [
        ProductVariationModel(
            id: '1',
            attributeValues: {'Color': 'Green', 'Size': 'EU 34'},
            image: TImages.productImage1,
            price: 134,
            salePrice: 122.6,
            stock: 34,
            sku: 'NIKE001'),
        ProductVariationModel(
            id: '2',
            attributeValues: {'Color': 'Black', 'Size': 'EU 32'},
            image: TImages.productImage23,
            price: 132,
            stock: 0,
            sku: 'NIKE002'),
      ],
      productType: 'ProductType.variable',
    ),
  ];
}

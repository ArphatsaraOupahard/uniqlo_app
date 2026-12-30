import 'package:flutter/material.dart';

class SwatchColor {
  final String label;
  final Color color;
  const SwatchColor(this.label, this.color);
}

class Product {
  static const String assetDir = 'assets/images';

  final String id;
  final String name;
  final String category; // Bottoms, Tops, Outerwear
  final String fileName;
  final int price;
  final int discountPercent;
  final String tag;
  final List<SwatchColor> colors;
  final List<String> sizes;

  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.fileName,
    required this.price,
    this.discountPercent = 0,
    this.tag = '',
    required this.colors,
    this.sizes = const ['XS', 'S', 'M', 'L', 'XL'],
  });

  String get imagePath => '$assetDir/$fileName';

  bool get hasDiscount => discountPercent > 0;
  int get salePrice =>
      hasDiscount ? (price * (100 - discountPercent) / 100).round() : price;

  static const List<SwatchColor> _defaultColors = [
    SwatchColor('09 BLACK', Color(0xFF1A1A1A)),
    SwatchColor('01 OFF WHITE', Color(0xFFF5F5F3)),
    SwatchColor('69 NAVY', Color(0xFF1F365D)),
  ];

  static const List<Product> homeItems = [
    Product(
      id: 'p1',
      name: 'กางเกง Culotte ผ้า Drapey เดนิม (44-48 cm)',
      category: 'Bottoms',
      fileName: 'culotte_denim.jpg',
      price: 1290,
      discountPercent: 20,
      tag: 'LIMITED OFFER',
      colors: [
        SwatchColor('63 BLUE', Color(0xFF5B82A6)),
        SwatchColor('69 NAVY', Color(0xFF1F365D)),
        SwatchColor('01 OFF WHITE', Color(0xFFF3F3F1)),
      ],
    ),
    Product(
      id: 'p2',
      name: 'กางเกงขาสั้น ผ้าเดนิม | JW ANDERSON',
      category: 'Bottoms',
      fileName: 'denim_shorts.jpg',
      price: 1490,
      tag: 'NEW',
      colors: [
        SwatchColor('01 OFF WHITE', Color(0xFFF4F3EE)),
        SwatchColor('64 BLUE', Color(0xFF6B8EB3)),
      ],
    ),
    Product(
      id: 'p3',
      name: 'ยีนส์ ขาบาร์เรล (Baggy Barrel) ความยาวพิเศษ',
      category: 'Bottoms',
      fileName: 'baggy_barrel_jeans.jpg',
      price: 1490,
      discountPercent: 15,
      tag: 'APP PRICE',
      colors: [
        SwatchColor('63 BLUE', Color(0xFF6284A6)),
        SwatchColor('09 BLACK', Color(0xFF1E1E1E)),
      ],
    ),
    Product(
      id: 'p4',
      name: 'ยีนส์ ทรงตรง เอวต่ำ',
      category: 'Bottoms',
      fileName: 'low_rise_straight_jeans.jpg',
      price: 1490,
      colors: [
        SwatchColor('62 LIGHT BLUE', Color(0xFF9BB6D1)),
        SwatchColor('68 BLUE', Color(0xFF2F4F76)),
      ],
    ),
    Product(
      id: 'p5',
      name: 'ยีนส์ EZY',
      category: 'Bottoms',
      fileName: 'ezy_jeans.jpg',
      price: 1290,
      discountPercent: 25,
      tag: 'SALE',
      colors: [
        SwatchColor('32 BEIGE', Color(0xFFCBBBA4)),
        SwatchColor('69 NAVY', Color(0xFF1B2E4B)),
        SwatchColor('09 BLACK', Color(0xFF191919)),
      ],
    ),
    Product(
      id: 'p6',
      name: 'สายเดี่ยว ผ้าถัก (Pointelle) มีลาย',
      category: 'Tops',
      fileName: 'pointelle_cami.jpg',
      price: 590,
      discountPercent: 20,
      tag: 'LIMITED OFFER',
      colors: _defaultColors,
    ),
    Product(
      id: 'p7',
      name: 'เสื้อแขนกุด ผ้าลายนูน (Ribbed) ลายดอกไม้',
      category: 'Tops',
      fileName: 'ribbed_floral_tank.jpg',
      price: 390,
      tag: 'NEW',
      colors: _defaultColors,
    ),
    Product(
      id: 'p8',
      name: 'เสื้อแขนกุด AIRism เสริมบรา',
      category: 'Tops',
      fileName: 'airism_bra_tank.jpg',
      price: 790,
      discountPercent: 10,
      tag: 'LIMITED OFFER',
      colors: _defaultColors,
    ),
    Product(
      id: 'p9',
      name: 'เสื้อคาร์ดิแกน กันยูวี UV Protection คอกลม',
      category: 'Outerwear',
      fileName: 'uv_cardigan.jpg',
      price: 990,
      discountPercent: 15,
      tag: 'APP PRICE',
      colors: _defaultColors,
    ),
    Product(
      id: 'p10',
      name: 'เสื้อยืด ทรงมินิ แขนยาว Raglan',
      category: 'Tops',
      fileName: 'Raglan_mini_tee.jpg',
      price: 590,
      colors: _defaultColors,
    ),
    Product(
      id: 'p11',
      name: 'AIRism Collection (UAIRism)',
      category: 'Tops',
      fileName: 'UAIRism.jpg',
      price: 590,
      discountPercent: 10,
      tag: 'LIMITED OFFER',
      colors: _defaultColors,
    ),
    Product(
      id: 'p12',
      name: 'เสื้อยืด ทรงมินิ ลายทาง',
      category: 'Tops',
      fileName: 'mini_stripe_tee_red.jpg',
      price: 490,
      discountPercent: 20,
      tag: 'SALE',
      colors: _defaultColors,
    ),
    Product(
      id: 'p13',
      name: 'เสื้อยืด ทรงมินิ ลายทาง | JW ANDERSON',
      category: 'Tops',
      fileName: 'mini_stripe_tee_jwa.jpg',
      price: 690,
      tag: 'NEW',
      colors: _defaultColors,
    ),
    Product(
      id: 'p14',
      name: 'เสื้อยืด ผ้าลายนูน (Ribbed) คอกระดุม',
      category: 'Tops',
      fileName: 'ribbed_button_tee.jpg',
      price: 590,
      discountPercent: 15,
      tag: 'APP PRICE',
      colors: _defaultColors,
    ),
    Product(
      id: 'p15',
      name: 'เสื้อยืด ผ้าลายนูน (Ribbed) คอกระดุม แขนยาว',
      category: 'Tops',
      fileName: 'ribbed_button_ls.jpg',
      price: 790,
      colors: _defaultColors,
    ),
    Product(
      id: 'p16',
      name: 'เสื้อยืด ผ้าวาฟเฟิล',
      category: 'Tops',
      fileName: 'waffle_ls_tee.jpg',
      price: 890,
      discountPercent: 25,
      tag: 'LIMITED OFFER',
      colors: _defaultColors,
    ),
    Product(
      id: 'p17',
      name: 'เสื้อยืด AIRism ผ้าคอตตอน ลายทาง',
      category: 'Tops',
      fileName: 'airism_cotton_stripe.jpg',
      price: 590,
      tag: 'NEW',
      colors: _defaultColors,
    ),
    Product(
      id: 'p18',
      name: 'เสื้อยืด Dry ผ้าวาฟเฟิล คอกระดุม',
      category: 'Tops',
      fileName: 'dry_waffle_henley.jpg',
      price: 790,
      discountPercent: 15,
      tag: 'SALE',
      colors: _defaultColors,
    ),
    Product(
      id: 'p19',
      name: 'เสื้อยืด Ultra Stretch Active',
      category: 'Tops',
      fileName: 'ultra_stretch_active.jpg',
      price: 590,
      colors: _defaultColors,
    ),
    Product(
      id: 'p20',
      name: 'เสื้อสายเดี่ยว AIRism เสริมบรา',
      category: 'Tops',
      fileName: 'airism_bra_cami.jpg',
      price: 790,
      discountPercent: 10,
      tag: 'LIMITED OFFER',
      colors: _defaultColors,
    ),
  ];

  static Product fromAssetPath(String fullAssetPath) {
    final fileName = fullAssetPath.split('/').last;
    final baseName = fileName.split('.').first.replaceAll('_', ' ');
    return Product(
      id: 'asset_$fileName',
      name: baseName,
      category: 'Tops',
      fileName: fileName,
      price: 590,
      colors: _defaultColors,
    );
  }
}
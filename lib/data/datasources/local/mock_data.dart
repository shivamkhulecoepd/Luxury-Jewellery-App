import '../../models/cart.dart';
import '../../models/product.dart';

/// Mock data for development/demo purposes
class MockData {
  MockData._();

  // Live rates (mock)
  static RateInfo get currentRates => RateInfo(
    date: DateTime.now(),
    gold22kPerGram: 7425,
    gold24kPerGram: 8100,
    silverPerGram: 92,
    source: 'Live Market Rate',
    lastUpdated: DateTime.now(),
  );

  // Categories
  static List<Map<String, dynamic>> get categories => [
    {'id': 'rings', 'name': 'Rings', 'icon': 'rings'},
    {'id': 'necklaces', 'name': 'Necklaces', 'icon': 'necklaces'},
    {'id': 'earrings', 'name': 'Earrings', 'icon': 'earrings'},
    {'id': 'bangles', 'name': 'Bangles', 'icon': 'bangles'},
    {'id': 'bracelets', 'name': 'Bracelets', 'icon': 'bracelets'},
    {'id': 'pendants', 'name': 'Pendants', 'icon': 'pendants'},
    {'id': 'mangalsutra', 'name': 'Mangalsutra', 'icon': 'mangalsutra'},
    {'id': 'mens', 'name': "Men's", 'icon': 'mens'},
  ];

  // Occasions
  static List<Map<String, dynamic>> get occasions => [
    {'id': 'wedding', 'name': 'Wedding'},
    {'id': 'engagement', 'name': 'Engagement'},
    {'id': 'daily', 'name': 'Daily Wear'},
    {'id': 'festive', 'name': 'Festive'},
    {'id': 'gifting', 'name': 'Gifting'},
  ];

  // Products
  static List<Product> get products => [
    // Premium Collection
    Product(
      id: 'p001',
      name: 'Royal Kundan Bridal Set',
      description:
          'Exquisite bridal set featuring handcrafted kundan work with natural polki diamonds. Each piece is a testament to traditional Indian craftsmanship passed down through generations of master artisans.',
      images: [
        'https://images.unsplash.com/photo-1611591437281-460bfbe1220a?w=800',
        'https://images.unsplash.com/photo-1602173574767-37ac01994b2a?w=800',
      ],
      category: 'necklaces',
      tier: ProductTier.premium,
      metalType: 'Gold',
      purity: 22,
      weightGrams: 45,
      makingChargeType: MakingChargeType.percentage,
      makingChargeValue: 25,
      stoneCharges: 150000,
      availableSizes: ['16"', '18"', '20"'],
      stock: 2,
      rating: 4.9,
      reviewCount: 127,
      isCustomizable: true,
      isFeatured: true,
      tags: ['bridal', 'kundan', 'polki', 'wedding'],
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    ),
    Product(
      id: 'p002',
      name: 'Diamond Solitaire Necklace',
      description:
          'A timeless diamond solitaire necklace featuring an internationally certified diamond. The minimal design allows the brilliant cut diamond to take center stage.',
      images: [
        'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=800',
      ],
      category: 'necklaces',
      tier: ProductTier.premium,
      metalType: 'Gold',
      purity: 24,
      weightGrams: 8,
      makingChargeType: MakingChargeType.percentage,
      makingChargeValue: 20,
      stoneCharges: 250000,
      availableSizes: ['14"', '16"'],
      stock: 5,
      rating: 4.8,
      reviewCount: 89,
      isCustomizable: true,
      isFeatured: true,
      tags: ['diamond', 'solitaire', 'elegant'],
      createdAt: DateTime.now().subtract(const Duration(days: 15)),
    ),
    Product(
      id: 'p003',
      name: 'Antique Gold Jhumka Earrings',
      description:
          'Heritage-inspired jhumka earrings with intricate antique gold finish. Features temple motif design with hanging pearl drops.',
      images: [
        'https://images.unsplash.com/photo-1535632066927-ab7c9ab60908?w=800',
      ],
      category: 'earrings',
      tier: ProductTier.premium,
      metalType: 'Gold',
      purity: 22,
      weightGrams: 15,
      makingChargeType: MakingChargeType.percentage,
      makingChargeValue: 22,
      stoneCharges: 15000,
      availableSizes: ['Standard'],
      stock: 3,
      rating: 4.7,
      reviewCount: 56,
      isCustomizable: true,
      tags: ['jhumka', 'antique', 'pearl'],
      createdAt: DateTime.now().subtract(const Duration(days: 20)),
    ),

    // Signature Collection
    Product(
      id: 's001',
      name: 'Everyday Gold Chain Set',
      description:
          'Lightweight everyday gold chain perfect for daily wear. Comes with matching studs for a coordinated look.',
      images: [
        'https://goldenleafjewels.com/cdn/shop/files/IMG_20251124_085821.jpg?v=1763967546&width=1946',
      ],
      category: 'necklaces',
      tier: ProductTier.signature,
      metalType: 'Gold',
      purity: 18,
      weightGrams: 12,
      makingChargeType: MakingChargeType.percentage,
      makingChargeValue: 18,
      stoneCharges: 0,
      availableSizes: ['16"', '18"'],
      stock: 25,
      rating: 4.6,
      reviewCount: 234,
      tags: ['daily wear', 'lightweight', 'chain'],
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    Product(
      id: 's002',
      name: 'Rose Gold Diamond Band',
      description:
          'Elegant rose gold band with channel-set diamonds. Perfect for stacking or wearing alone.',
      images: [
        'https://images.unsplash.com/photo-1605100804763-247f67b3557e?w=800',
      ],
      category: 'rings',
      tier: ProductTier.signature,
      metalType: 'Gold',
      purity: 18,
      weightGrams: 4,
      makingChargeType: MakingChargeType.percentage,
      makingChargeValue: 20,
      stoneCharges: 25000,
      availableSizes: ['5', '6', '7', '8', '9', '10'],
      stock: 15,
      rating: 4.5,
      reviewCount: 178,
      tags: ['ring', 'diamond', 'band', 'rose gold'],
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    Product(
      id: 's003',
      name: 'Temple Gold Bangle Set',
      description:
          'Traditional temple-inspired bangle set featuring intricate carvings of deities and motifs.',
      images: [
        'https://images.unsplash.com/photo-1610694955371-d4a3e0ce4b52?w=800',
      ],
      category: 'bangles',
      tier: ProductTier.signature,
      metalType: 'Gold',
      purity: 22,
      weightGrams: 28,
      makingChargeType: MakingChargeType.percentage,
      makingChargeValue: 20,
      stoneCharges: 5000,
      availableSizes: ['2.4"', '2.6"', '2.8"'],
      stock: 12,
      rating: 4.7,
      reviewCount: 145,
      tags: ['bangles', 'temple', 'traditional'],
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    Product(
      id: 's004',
      name: 'Gold Plated Pearl Drop Earrings',
      description:
          'Stylish gold plated earrings with natural freshwater pearl drops. Versatile design for office or evening wear.',
      images: [
        'https://images.unsplash.com/photo-1588444837495-c6cfeb53f32d?w=800',
      ],
      category: 'earrings',
      tier: ProductTier.signature,
      metalType: 'Gold',
      purity: 18,
      weightGrams: 6,
      makingChargeType: MakingChargeType.percentage,
      makingChargeValue: 15,
      stoneCharges: 2000,
      availableSizes: ['Standard'],
      stock: 30,
      rating: 4.4,
      reviewCount: 89,
      tags: ['pearl', 'drop', 'office wear'],
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),

    // Essentials Collection
    Product(
      id: 'e001',
      name: 'Silver Oxidised Jhumka Copy',
      description:
          'Trendy oxidized silver finish jhumka earrings. Perfect for festive occasions and ethnic wear.',
      images: [
        'https://images.unsplash.com/photo-1630019852942-f89202989a59?w=800',
      ],
      category: 'earrings',
      tier: ProductTier.essentials,
      metalType: 'Silver',
      purity: 92,
      weightGrams: 8,
      makingChargeType: MakingChargeType.flat,
      makingChargeValue: 150,
      stoneCharges: 0,
      availableSizes: ['Standard'],
      stock: 50,
      rating: 4.3,
      reviewCount: 312,
      tags: ['silver', 'oxidised', 'jhumka', 'trendy'],
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Product(
      id: 'e002',
      name: 'Gold Plated Chain Set',
      description:
          'Elegant gold plated chain with matching studs. Budget-friendly without compromising on style.',
      images: [
        'https://images.unsplash.com/photo-1602173574767-37ac01994b2a?w=800',
      ],
      category: 'necklaces',
      tier: ProductTier.essentials,
      metalType: 'Gold Plated',
      purity: 0,
      weightGrams: 5,
      makingChargeType: MakingChargeType.flat,
      makingChargeValue: 200,
      stoneCharges: 0,
      availableSizes: ['16"', '18"'],
      stock: 100,
      rating: 4.2,
      reviewCount: 456,
      tags: ['gold plated', 'chain', 'budget'],
      createdAt: DateTime.now(),
    ),
    Product(
      id: 'e003',
      name: 'Artificial Kundan Studs',
      description:
          'Sparkling artificial kundan studs with mirror work. Perfect for daily wear and gifting.',
      images: [
        'https://gehnashop.com/cdn/shop/files/WhatsAppImage2023-08-02at6.18.48PM_1_1.jpg?v=1690985164',
      ],
      category: 'earrings',
      tier: ProductTier.essentials,
      metalType: 'Alloy',
      purity: 0,
      weightGrams: 3,
      makingChargeType: MakingChargeType.flat,
      makingChargeValue: 100,
      stoneCharges: 0,
      availableSizes: ['Standard'],
      stock: 200,
      rating: 4.1,
      reviewCount: 678,
      tags: ['artificial', 'kundan', 'studs', 'gifting'],
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
    Product(
      id: 'e004',
      name: 'Silver Chain Bracelet',
      description:
          'Delicate sterling silver chain bracelet with toggle clasp. Lightweight and comfortable for all-day wear.',
      images: [
        'https://images.unsplash.com/photo-1611591437281-460bfbe1220a?w=800',
      ],
      category: 'bracelets',
      tier: ProductTier.essentials,
      metalType: 'Silver',
      purity: 92,
      weightGrams: 5,
      makingChargeType: MakingChargeType.flat,
      makingChargeValue: 120,
      stoneCharges: 0,
      availableSizes: ['6"', '7"', '8"'],
      stock: 75,
      rating: 4.4,
      reviewCount: 234,
      tags: ['silver', 'bracelet', 'delicate'],
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  // Banners
  static List<Map<String, dynamic>> get banners => [
    {
      'id': 'b001',
      'title': 'Wedding Collection 2026',
      'subtitle': 'Exquisite pieces for your special day',
      'image':
          'https://images.unsplash.com/photo-1515934751635-c81c6bc9a2d8?w=1200',
      'tier': 'premium',
      'category': 'necklace',
      'collectionId': 'wedding',
      'action': '/collections',
    },
    {
      'id': 'b002',
      'title': 'Daily Gold Essentials',
      'subtitle': 'Lightweight designs for everyday elegance',
      'image':
          'https://plus.unsplash.com/premium_photo-1661645433820-24c8604e4db5?q=80&w=1200&auto=format&fit=crop',
      'tier': 'signature',
      'category': 'rings',
      'collectionId': 'essentials',
      'action': '/collections',
    },
    {
      'id': 'b003',
      'title': 'Festive Season Sale',
      'subtitle': 'Up to 30% off on selected items',
      'image':
          'https://images.unsplash.com/photo-1602173574767-37ac01994b2a?w=1200',
      'tier': 'premium',
      'category': null,
      'collectionId': 'sale',
      'action': '/collections',
    },
  ];

  // Onboarding slides
  static List<Map<String, dynamic>> get onboardingSlides => [
    {
      'title': 'Crafted with Passion',
      'subtitle':
          'Each piece tells a story of tradition, artistry, and timeless beauty',
      'image':
          'https://images.unsplash.com/photo-1515934751635-c81c6bc9a2d8?w=800',
    },
    {
      'title': 'Three Worlds, One House',
      'subtitle':
          'Premium, Signature, and Essentials — curated collections for every milestone',
      'image':
          'https://images.unsplash.com/photo-1611591437281-460bfbe1220a?w=800',
    },
    {
      'title': 'Trust That Shines',
      'subtitle': 'BIS Hallmark certified • Secure payments • Easy returns',
      'image':
          'https://images.unsplash.com/photo-1605100804763-247f67b3557e?w=800',
    },
  ];

  // Testimonials
  static List<Map<String, dynamic>> get testimonials => [
    {
      'name': 'Priya S.',
      'location': 'Mumbai',
      'text':
          'Found my dream bridal set here. The craftsmanship is absolutely stunning.',
      'rating': 5,
      'tier': 'Premium',
    },
    {
      'name': 'Anita R.',
      'location': 'Delhi',
      'text':
          'Love their everyday collection. Quality pieces that don\'t break the bank.',
      'rating': 5,
      'tier': 'Signature',
    },
    {
      'name': 'Meera K.',
      'location': 'Bangalore',
      'text': 'Best place for trendy accessories. New designs every week!',
      'rating': 4,
      'tier': 'Essentials',
    },
  ];
}

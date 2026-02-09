import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: FoodPage(),
      ),
    );
  }
}

class FoodPage extends StatelessWidget {
  const FoodPage({super.key});

  static const List<String> foodOptions = [
    'محاشي',
    'حلويات',
    'مشويات',
    'بيتزا',
    '🔥 الافضل',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 180,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                "assets/banner.png",
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 12)),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 40,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                reverse: true,
                itemCount: foodOptions.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade100,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        foodOptions[index],
                        style: const TextStyle(fontSize: 14, color: Colors.black),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 12)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FoodInfoCard(
                image: 'assets/image.png',
                name: 'اسم الطعم هنا',
                description: 'طعام بحري , مشويات , اكلات سريعة',
                rating: 5.0,
                reviews: 100,
                delivery: 'متاح التوصيل',
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 12)),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                '🔥 الافضل',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(12),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.7,
              ),
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final foodCards = [
                    const FoodCard(
                      image: 'assets/pizza.png',
                      description: 'معكرونه بالصوص و قطع بانية حار',
                      subtitle: '2.20 د.ك',
                    ),
                    const FoodCard(
                      image: 'assets/salad.png',
                      description: 'معكرونه بالصوص و قطع بانية حار',
                      subtitle: '2.20 د.ك',
                    ),
                    const FoodCard(
                      image: 'assets/pasta.png',
                      description: 'معكرونه بالصوص و قطع بانية حار',
                      subtitle: '2.20 د.ك',
                    ),
                    const FoodCard(
                      image: 'assets/chicken.png',
                      description: 'معكرونه بالصوص و قطع بانية حار',
                      subtitle: '2.20 د.ك',
                    ),
                  ];
                  return foodCards[index];
                },
                childCount: 4,
              ),
            ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                '🍕 بيتزا',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context, index) {
                final pizzaItems = [
                  const VerticalFoodCard(
                    image: 'assets/pasta2.png',
                    title: 'معكرونه بالصوص و قطع بانية حار',
                    description:
                    'هناك حقيقة مثبتة منذ زمن طويل وهي أن المحتوى المقروء لصفحة ما سيلهي القارئ عن التركيز على الشكل الخارجي للنص أو شكل توضع الفقرات في الصفحة التي يقرأها',
                    subtitle: '2.20 د.ك',
                  ),
                  const VerticalFoodCard(
                    image: 'assets/pasta2.png',
                    title: 'معكرونه بالصوص و قطع بانية حار',
                    description:
                    'هناك حقيقة مثبتة منذ زمن طويل وهي أن المحتوى المقروء لصفحة ما سيلهي القارئ عن التركيز على الشكل الخارجي للنص أو شكل توضع الفقرات في الصفحة التي يقرأها',
                    subtitle: '2.20 د.ك',
                  ),
                  const VerticalFoodCard(
                    image: 'assets/pasta2.png',
                    title: 'معكرونه بالصوص و قطع بانية حار',
                    description:
                    'هناك حقيقة مثبتة منذ زمن طويل وهي أن المحتوى المقروء لصفحة ما سيلهي القارئ عن التركيز على الشكل الخارجي للنص أو شكل توضع الفقرات في الصفحة التي يقرأها',
                    subtitle: '2.20 د.ك',
                  ),
                ];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  child: pizzaItems[index],
                );
              },
              childCount: 3,
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '0.00 ج.م',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      '0',
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                  const Text(
                    'الإطلاع علي السلة',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class FoodInfoCard extends StatelessWidget {
  final String image;
  final String name;
  final String description;
  final double rating;
  final int reviews;
  final String delivery;

  const FoodInfoCard({
    super.key,
    required this.image,
    required this.name,
    required this.description,
    required this.rating,
    required this.reviews,
    required this.delivery,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: const [
              Icon(Icons.favorite, size: 24),
              SizedBox(height: 8),
              Icon(Icons.share, size: 24),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.fastfood, size: 16),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text('($reviews) $rating', style: const TextStyle(fontSize: 12)),
                    const SizedBox(width: 4),
                    const Icon(Icons.star, size: 14),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(delivery, style: const TextStyle(fontSize: 12)),
                    const SizedBox(width: 4),
                    const Icon(Icons.fire_truck, size: 14),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(image, width: 80, height: 80, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}

class FoodCard extends StatelessWidget {
  final String image;
  final String description;
  final String subtitle;

  const FoodCard({
    super.key,
    required this.image,
    required this.description,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.asset(
                image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            child: Text(
              description,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            child: Text(
              subtitle,
              style: TextStyle(color: Colors.grey.shade600, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }
}

class VerticalFoodCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final String subtitle;

  const VerticalFoodCard({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(12)),
            child: Image.asset(
              image,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 12)),
                  const SizedBox(height: 2),
                  Text(description,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: Colors.black, fontSize: 10)),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      style:
                      const TextStyle(color: Colors.black, fontSize: 10)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// lib/HomeScreen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'Product.dart';
import 'CartScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Product> products = List.generate(20, (index) {
    return Product(
      id: 'p${index + 1}',
      title: 'Product ${index + 1}',
      description: 'Description for product ${index + 1}. Very nice item.',
      image: 'https://picsum.photos/seed/picsum$index/400/300',
      price: (index + 1) * 1500,
    );
  });

  final List<Product> cart = [];
  final Set<String> favorites = {};

  final List<Map<String, dynamic>> categories = [
    {'icon': Icons.directions_car, 'label': 'AUTOS'},
    {'icon': Icons.home_work, 'label': 'PROPERTIES'},
    {'icon': Icons.phone_android, 'label': 'MOBILES'},
    {'icon': Icons.tv, 'label': 'ELECTRONICS'},
    {'icon': Icons.chair, 'label': 'FURNITURE'},
    {'icon': Icons.work, 'label': 'JOBS'},
    {'icon': Icons.more_horiz, 'label': 'MORE'},
  ];

  bool showLocalHeaderImage = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Row(
          children: [
            const Icon(Icons.location_on, color: Colors.black54, size: 18),
            const SizedBox(width: 4),
            Expanded(
              child: Row(
                children: const [
                  Text(
                    'Karamsad, Gujarat',
                    style: TextStyle(color: Colors.black87, fontSize: 13),
                  ),
                  Icon(Icons.keyboard_arrow_down, color: Colors.black54, size: 16),
                ],
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none, color: Colors.black54, size: 20),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(54),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.search, color: Colors.black45, size: 18),
                        SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            "Find Cars, Mobile Phones and more...",
                            style: TextStyle(color: Colors.black45, fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.indigo,
                  child: IconButton(
                    icon: const Icon(Icons.filter_list, color: Colors.white, size: 20),
                    onPressed: () {},
                  ),
                )
              ],
            ),
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 100,
                  color: Colors.grey.shade200,
                  child: showLocalHeaderImage
                      ? Builder(builder: (context) {
                    final path = '/mnt/data/olx.png';
                    if (File(path).existsSync()) {
                      return Image.file(File(path), fit: BoxFit.cover, width: double.infinity);
                    } else {
                      return Image.network('https://picsum.photos/800/200', fit: BoxFit.cover);
                    }
                  })
                      : Image.network('https://picsum.photos/800/200', fit: BoxFit.cover),
                ),
              ),
            ),
          ),

          // categories horizontal
          SliverToBoxAdapter(
            child: SizedBox(
              height: 88,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 6),
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    return Column(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1.5))
                            ],
                          ),
                          child: IconButton(
                            icon: Icon(cat['icon'], color: Colors.indigo, size: 22),
                            onPressed: () {},
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(cat['label'], style: const TextStyle(fontSize: 11)),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),

          // section title
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Fresh recommendations", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  Text("See all", style: TextStyle(color: Colors.indigo, fontSize: 13)),
                ],
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                final p = products[index];
                final inCart = cart.contains(p);
                final isFav = favorites.contains(p.id);
                return ProductCard(
                  product: p,
                  inCart: inCart,
                  isFav: isFav,
                  onToggleCart: () {
                    setState(() {
                      if (inCart) cart.remove(p);
                      else cart.add(p);
                    });
                  },
                  onToggleFav: () {
                    setState(() {
                      if (isFav) favorites.remove(p.id);
                      else favorites.add(p.id);
                    });
                  },
                );
              }, childCount: products.length),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 5,
                crossAxisSpacing: 5,
                childAspectRatio: 0.6, // keep same height ratio
              ),
            ),
          ),

          // recently posted section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text("Recently posted", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  Text("See all", style: TextStyle(color: Colors.indigo, fontSize: 13)),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 230, // match height similar to grid
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final p = products[i];
                  final inCart = cart.contains(p);
                  final isFav = favorites.contains(p.id);
                  return SizedBox(
                    width: 260, // smaller width
                    child: Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: const EdgeInsets.all(4), // reduce padding
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 6,
                              child: Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
                                    child: Image.network(p.image, width: double.infinity, fit: BoxFit.cover),
                                  ),
                                  Positioned(
                                    right: 4,
                                    top: 4,
                                    child: GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          if (isFav) favorites.remove(p.id);
                                          else favorites.add(p.id);
                                        });
                                      },
                                      child: CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Colors.white70,
                                        child: Icon(isFav ? Icons.favorite : Icons.favorite_border, size: 14, color: isFav ? Colors.red : Colors.black54),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 4,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(p.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                                  const SizedBox(height: 2),
                                  Text("Rs ${p.price}", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 11)),
                                  const Spacer(),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Text(p.description, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10)),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          setState(() {
                                            if (inCart) cart.remove(p);
                                            else cart.add(p);
                                          });
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: inCart ? Colors.red : Colors.green,
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        ),
                                        child: Text(inCart ? 'Remove' : 'Add', style: const TextStyle(fontSize: 10)),
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          SliverToBoxAdapter(child: const SizedBox(height: 28)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.indigo,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CartScreen(cartItems: cart)),
          ).then((_) => setState(() {}));
        },
        icon: const Icon(Icons.shopping_cart, size: 20),
        label: Text('${cart.length}  Cart', style: const TextStyle(fontSize: 14)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

// Product card widget used in grid
class ProductCard extends StatelessWidget {
  final Product product;
  final bool inCart;
  final bool isFav;
  final VoidCallback onToggleCart;
  final VoidCallback onToggleFav;

  const ProductCard({
    super.key,
    required this.product,
    required this.inCart,
    required this.isFav,
    required this.onToggleCart,
    required this.onToggleFav,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(4), // reduce padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 7,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
                    child: Image.network(product.image, width: double.infinity, fit: BoxFit.cover),
                  ),
                  Positioned(
                    left: 4,
                    top: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(color: Colors.yellow.shade700, borderRadius: BorderRadius.circular(4)),
                      child: const Text('FEATURED', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  Positioned(
                    right: 4,
                    top: 4,
                    child: GestureDetector(
                      onTap: onToggleFav,
                      child: CircleAvatar(
                        radius: 12,
                        backgroundColor: Colors.white70,
                        child: Icon(isFav ? Icons.favorite : Icons.favorite_border, size: 14, color: isFav ? Colors.red : Colors.black54),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Expanded(
              flex: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 2),
                  Text(product.description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 10)),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Rs ${product.price}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green, fontSize: 11)),
                      ElevatedButton(
                        onPressed: onToggleCart,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: inCart ? Colors.red : Colors.green,
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        ),
                        child: Text(inCart ? 'Remove' : 'Add', style: const TextStyle(fontSize: 10)),
                      )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

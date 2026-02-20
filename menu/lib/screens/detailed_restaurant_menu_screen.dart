import 'package:flutter/material.dart';
import 'dish_detail_screen.dart';
import 'restaurant_menu_screen.dart';

class DetailedRestaurantMenuScreen extends StatefulWidget {
  const DetailedRestaurantMenuScreen({super.key});

  @override
  State<DetailedRestaurantMenuScreen> createState() => _DetailedRestaurantMenuScreenState();
}

class _DetailedRestaurantMenuScreenState extends State<DetailedRestaurantMenuScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101D17),
      body: Column(
        children: [
          // Header
          SafeArea(
            child: Container(
              color: const Color(0xFF101D17).withValues(alpha: 0.8),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 30),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const Expanded(
                          child: Text(
                            'The Italian Place',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.account_balance_wallet, color: Colors.white),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const RestaurantMenuScreen(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  
                  // Tab Bar
                  Container(
                    decoration: const BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Colors.white10),
                      ),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      indicatorColor: const Color(0xFF22C55E),
                      indicatorWeight: 2,
                      labelColor: const Color(0xFF22C55E),
                      unselectedLabelColor: Colors.white60,
                      labelStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      tabs: const [
                        Tab(text: 'Appetizers'),
                        Tab(text: 'Main Courses'),
                        Tab(text: 'Desserts'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Tab Bar View
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildMenuSection(_appetizers),
                _buildMenuSection(_mainCourses),
                _buildMenuSection(_desserts),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection(List<MenuItem> items) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: items.length,
      separatorBuilder: (context, index) => const Divider(
        color: Colors.white10,
        height: 32,
      ),
      itemBuilder: (context, index) {
        final item = items[index];
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const DishDetailScreen(),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Item Image
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: NetworkImage(item.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                
                const SizedBox(width: 16),
                
                // Item Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      
                      const SizedBox(height: 4),
                      
                      Text(
                        item.description,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 14,
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      
                      const SizedBox(height: 8),
                      
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '\$${item.price.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: Color(0xFF22C55E),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFF22C55E),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Add',
                              style: TextStyle(
                                color: Color(0xFF101D17),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  final List<MenuItem> _appetizers = [
    MenuItem(
      'Bruschetta',
      'Grilled bread topped with fresh tomatoes, basil, and mozzarella',
      8.99,
      'https://images.unsplash.com/photo-1572695157366-5e585ab2b69f?w=400',
    ),
    MenuItem(
      'Calamari Fritti',
      'Crispy fried squid rings served with marinara sauce',
      12.99,
      'https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?w=400',
    ),
    MenuItem(
      'Caprese Salad',
      'Fresh mozzarella, tomatoes, and basil with balsamic glaze',
      10.50,
      'https://images.unsplash.com/photo-1608897013039-887f21d8c804?w=400',
    ),
  ];

  final List<MenuItem> _mainCourses = [
    MenuItem(
      'Spaghetti Carbonara',
      'Classic pasta with eggs, cheese, pancetta, and black pepper',
      15.50,
      'https://images.unsplash.com/photo-1621996346565-e3dbc353d2e5?w=400',
    ),
    MenuItem(
      'Chicken Parmigiana',
      'Breaded chicken breast with marinara sauce and melted cheese',
      18.99,
      'https://images.unsplash.com/photo-1632778149955-e80f8ceca2e8?w=400',
    ),
    MenuItem(
      'Margherita Pizza',
      'Traditional pizza with tomato sauce, mozzarella, and fresh basil',
      14.00,
      'https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?w=400',
    ),
  ];

  final List<MenuItem> _desserts = [
    MenuItem(
      'Tiramisu',
      'Classic Italian dessert with coffee-soaked ladyfingers and mascarpone',
      7.50,
      'https://images.unsplash.com/photo-1571877227200-a0d98ea607e9?w=400',
    ),
    MenuItem(
      'Panna Cotta',
      'Silky smooth vanilla custard with berry compote',
      6.99,
      'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=400',
    ),
    MenuItem(
      'Gelato',
      'Artisanal Italian ice cream - ask about today\'s flavors',
      5.50,
      'https://images.unsplash.com/photo-1567206563064-6f60f40a2b57?w=400',
    ),
  ];
}

class MenuItem {
  final String name;
  final String description;
  final double price;
  final String imageUrl;

  MenuItem(this.name, this.description, this.price, this.imageUrl);
}

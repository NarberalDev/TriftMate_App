import 'package:flutter/material.dart';

import '../models/product.dart';
import '../data/dummy_products.dart';
import '../data/profile_data.dart';
import '../navigation/app_routes.dart';
import 'product_detail_page.dart';
import 'search_page.dart';

class HomePage extends StatefulWidget {
  final String userName;

  const HomePage({super.key, required this.userName});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const Color backgroundColor = Color(0xFFF8F7F1);
  static const Color primaryColor = Color(0xFF244C32);
  static const Color textColor = Color(0xFF202820);
  static const Color secondaryColor = Color(0xFF737A71);
  static const Color bannerColor = Color(0xFFE1E8DA);

  static const int _currentIndex = 0;
  final _searchController = TextEditingController();
  final _searchState = _HomeSearchState();

  // Tetap menggunakan model Product yang sudah ada.
  final List<Product> products = dummyProducts;

  @override
  void dispose() {
    _searchController.dispose();
    _searchState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(22, 20, 22, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildHeader(),
                        const SizedBox(height: 24),
                        _buildSearchBar(),
                        const SizedBox(height: 22),
                        _buildSdgBanner(),
                        const SizedBox(height: 28),
                        _buildSectionHeader(),
                        const SizedBox(height: 16),
                        _buildProductContent(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 700),
                child: _buildBottomNavigation(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    final name = widget.userName.trim().isEmpty
        ? 'there'
        : widget.userName.trim();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Good morning,',
                style: TextStyle(color: secondaryColor, fontSize: 13),
              ),
              const SizedBox(height: 4),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: textColor,
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Find your next favorite',
                style: TextStyle(color: secondaryColor, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Container(
          width: 44,
          height: 44,
          decoration: const BoxDecoration(
            color: Color(0xFFE9E4D8),
            shape: BoxShape.circle,
          ),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: () => Navigator.pushNamed(context, AppRoutes.profile),
            child: ClipOval(
              child: Image.network(
                profileAvatarUrl,
                width: 44,
                height: 44,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const Center(
                  child: Text(
                    'RB',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Search Bar
  Widget _buildSearchBar() {
    return ListenableBuilder(
      listenable: _searchState,
      builder: (context, _) => TextField(
        controller: _searchController,
        onChanged: _searchState.updateQuery,
        decoration: InputDecoration(
          hintText: 'Search pre-loved fashion...',
          hintStyle: const TextStyle(color: Color(0xFF999E96), fontSize: 12),
          prefixIcon: const Icon(Icons.search, color: secondaryColor, size: 21),
          suffixIcon: _searchState.query.isEmpty
              ? null
              : IconButton(
                  onPressed: () {
                    _searchController.clear();
                    _searchState.clear();
                  },
                  icon: const Icon(Icons.clear, size: 18),
                  color: secondaryColor,
                  tooltip: 'Clear search',
                ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: Color(0xFFE9E8E1)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: primaryColor, width: 1.3),
          ),
        ),
      ),
    );
  }

  // SDG 12 Banner
  Widget _buildSdgBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: bannerColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'SDG 12',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Wear more.\nWaste less.',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 20,
                    height: 1.25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Give fashion a second life '
                  'with responsible shopping.',
                  style: TextStyle(
                    color: secondaryColor,
                    fontSize: 11,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.eco_outlined, color: primaryColor, size: 64),
        ],
      ),
    );
  }

  // Section Header
  Widget _buildSectionHeader() {
    return ListenableBuilder(
      listenable: _searchState,
      builder: (context, _) {
        final title = _searchState.query.isEmpty
            ? 'Freshly thrifted'
            : 'Search results';
        return Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.search);
              },
              child: const Text(
                'See all',
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Product Content / Empty State
  Widget _buildProductContent() {
    return ListenableBuilder(
      listenable: _searchState,
      builder: (context, _) {
        final isSearching = _searchState.query.isNotEmpty;
        final matchingProducts = _searchState.filterProducts(products);

        if (matchingProducts.isEmpty) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFE9E8E1)),
            ),
            child: Column(
              children: [
                Container(
                  width: 66,
                  height: 66,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE9EDE5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.checkroom_outlined,
                    color: primaryColor,
                    size: 34,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  isSearching ? 'No matching items' : 'Nothing here just yet',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  isSearching
                      ? 'Try another search to find pre-loved items.'
                      : 'New pre-loved treasures will appear here. Stay tuned!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: secondaryColor,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
                if (!isSearching) ...[
                  const SizedBox(height: 18),
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.sell);
                    },
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Sell an item'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: primaryColor,
                      side: const BorderSide(color: primaryColor),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        }

        final featuredProducts = matchingProducts.take(6).toList();
        return LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth >= 560 ? 3 : 2;
            final itemWidth =
                (constraints.maxWidth - 12 * (crossAxisCount - 1)) /
                crossAxisCount;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: featuredProducts.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                mainAxisExtent: itemWidth + 105,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final product = featuredProducts[index];
                return ProductGridCard(
                  product: product,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailPage(product: product),
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }

  // Bottom Navigation
  Widget _buildBottomNavigation() {
    final items = [
      _NavItem(Icons.home_outlined, 'Home'),
      _NavItem(Icons.search, 'Search'),
      _NavItem(Icons.add_circle_outline, 'Sell'),
      _NavItem(Icons.shopping_bag_outlined, 'Orders'),
      _NavItem(Icons.person_outline, 'Profile'),
    ];

    return Container(
      height: 68,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE1E0D8))),
      ),
      child: Row(
        children: List.generate(items.length, (index) {
          final item = items[index];
          final selected = _currentIndex == index;

          return Expanded(
            child: InkWell(
              onTap: () {
                if (index == _currentIndex) return;

                const routes = [
                  AppRoutes.home,
                  AppRoutes.search,
                  AppRoutes.sell,
                  AppRoutes.orders,
                  AppRoutes.profile,
                ];
                AppRoutes.goToTab(context, routes[index]);
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    item.icon,
                    size: 20,
                    color: selected ? primaryColor : const Color(0xFFADB2AB),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                      color: selected ? primaryColor : const Color(0xFFADB2AB),
                    ),
                  ),
                  if (selected) ...[
                    const SizedBox(height: 3),
                    Container(
                      width: 5,
                      height: 5,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: primaryColor,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem(this.icon, this.label);
}

class _HomeSearchState extends ChangeNotifier {
  String _query = '';

  String get query => _query;

  void updateQuery(String value) {
    final normalizedQuery = value.trim();
    if (_query == normalizedQuery) return;

    _query = normalizedQuery;
    notifyListeners();
  }

  void clear() => updateQuery('');

  List<Product> filterProducts(List<Product> products) {
    final queryTerms = _query
        .toLowerCase()
        .split(RegExp(r'\s+'))
        .where((term) => term.isNotEmpty)
        .toList();

    if (queryTerms.isEmpty) return products;

    return products.where((product) {
      final searchableText =
          '${product.title} ${product.brand} ${product.tags.join(' ')}'
              .toLowerCase();
      return queryTerms.every(searchableText.contains);
    }).toList();
  }
}

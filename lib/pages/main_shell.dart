import 'package:flutter/material.dart';
import '../services/app_state.dart';
import 'cart_page.dart';
import 'favorites_page.dart';
import 'product_page.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: AppState.instance,
      builder: (context, _) {
        final state = AppState.instance;
        return Scaffold(
          body: IndexedStack(
            index: _index,
            children: const [ProductPage(), FavoritesPage(), CartPage()],
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _index,
            onDestinationSelected: (i) => setState(() => _index = i),
            destinations: [
              const NavigationDestination(
                  icon: Icon(Icons.storefront), label: 'Home'),
              NavigationDestination(
                icon: Badge(
                  label: Text('${state.favorites.length}'),
                  isLabelVisible: state.favorites.isNotEmpty,
                  child: const Icon(Icons.favorite),
                ),
                label: 'Favorites',
              ),
              NavigationDestination(
                icon: Badge(
                  label: Text('${state.cartCount}'),
                  isLabelVisible: state.cartCount > 0,
                  child: const Icon(Icons.shopping_cart),
                ),
                label: 'Cart',
              ),
            ],
          ),
        );
      },
    );
  }
}

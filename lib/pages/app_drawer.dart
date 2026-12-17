import 'package:flutter/material.dart';
import '../services/app_state.dart';
import 'orders_page.dart';
import 'profile_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListenableBuilder(
        listenable: AppState.instance,
        builder: (context, _) {
          final state = AppState.instance;
          final p = state.profile;
          final hasName = p.name.trim().isNotEmpty;

          return ListView(
            padding: EdgeInsets.zero,
            children: [
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(color: Colors.indigo),
                accountName: Text(hasName ? p.name : 'Guest'),
                accountEmail: Text(
                  p.email.isNotEmpty
                      ? p.email
                      : 'Open "My Profile" to set up your account',
                ),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Text(
                    hasName ? p.name.trim()[0].toUpperCase() : '?',
                    style: const TextStyle(
                        fontSize: 28,
                        color: Colors.indigo,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('My Profile'),
                onTap: () => _open(context, const ProfilePage()),
              ),
              ListTile(
                leading: const Icon(Icons.receipt_long),
                title: const Text('My Orders'),
                trailing: state.orders.isEmpty
                    ? null
                    : Text('${state.orders.length}'),
                onTap: () => _open(context, const OrdersPage()),
              ),
            ],
          );
        },
      ),
    );
  }
}

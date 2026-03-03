import 'package:flutter/material.dart';
import 'package:fintrack/src/constants/color_constants.dart';

class AppDrawer extends StatelessWidget {
  final String userName;
  final String userEmail;
  final String? userAvatarUrl;
  final List<DrawerItem> items;
  final Function(DrawerItem) onItemSelected;
  final Function() onLogout;
  final Function() onSettings;
  final Function() onProfile;

  const AppDrawer({
    super.key,
    required this.userName,
    required this.userEmail,
    this.userAvatarUrl,
    required this.items,
    required this.onItemSelected,
    required this.onLogout,
    required this.onSettings,
    required this.onProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(
              userName,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            accountEmail: Text(userEmail),
            currentAccountPicture: CircleAvatar(
              backgroundImage: userAvatarUrl != null
                  ? NetworkImage(userAvatarUrl!)
                  : null,
              child: userAvatarUrl == null
                  ? Text(
                userName.isNotEmpty ? userName[0].toUpperCase() : 'U',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              )
                  : null,
            ),
            decoration: BoxDecoration(
              color: AppColors.primary,
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                ...items.map((item) => _buildDrawerItem(item, context)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Divider(color: AppColors.borderLight),
                ListTile(
                  leading: const Icon(Icons.settings_outlined),
                  title: const Text('Settings'),
                  onTap: onSettings,
                ),
                ListTile(
                  leading: const Icon(Icons.logout_outlined),
                  title: const Text('Logout'),
                  onTap: onLogout,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(DrawerItem item, BuildContext context) {
    return ListTile(
      leading: Icon(item.icon),
      title: Text(item.title),
      trailing: item.badgeCount != null
          ? Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          item.badgeCount.toString(),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      )
          : null,
      onTap: () => onItemSelected(item),
    );
  }
}

class DrawerItem {
  final String title;
  final IconData icon;
  final int? badgeCount;
  final String route;

  const DrawerItem({
    required this.title,
    required this.icon,
    this.badgeCount,
    required this.route,
  });
}
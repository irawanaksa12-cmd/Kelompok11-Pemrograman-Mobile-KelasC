
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../services/app_state.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = context.watch<AppState>();
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Pengguna'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 12),

          // FOTO PROFIL
          CircleAvatar(
            radius: 42,
            backgroundColor: colors.primaryContainer,
            child: Icon(
              s.isAdmin
                  ? Icons.admin_panel_settings
                  : Icons.person,
              size: 42,
              color: colors.primary,
            ),
          ),

          const SizedBox(height: 13),

          // NAMA PENGGUNA
          Text(
            s.userName,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
            ),
          ),

          // EMAIL PENGGUNA
          Text(
            s.userEmail,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: colors.onSurfaceVariant,
            ),
          ),

          const SizedBox(height: 28),

          // INFORMASI PROFIL
          _ProfileItem(
            icon: Icons.badge_outlined,
            title: s.isAdmin ? 'Role' : 'NIM',
            value: s.isAdmin
                ? 'Administrator'
                : '2024001001',
          ),

          const _ProfileItem(
            icon: Icons.school_outlined,
            title: 'Institusi',
            value: 'Institusi Kampus',
          ),

          const _ProfileItem(
            icon: Icons.info_outline,
            title: 'Versi Aplikasi',
            value: '1.0.0 • Prototype',
          ),

          const SizedBox(height: 20),

          // PENGATURAN DARK MODE
          Card(
            child: SwitchListTile(
              secondary: Icon(
                s.isDarkMode
                    ? Icons.dark_mode
                    : Icons.light_mode,
                color: colors.primary,
              ),

              title: const Text(
                'Dark Mode',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),

              subtitle: Text(
                s.isDarkMode
                    ? 'Mode gelap sedang aktif'
                    : 'Mode terang sedang aktif',
              ),

              value: s.isDarkMode,

              onChanged: (value) {
                context
                    .read<AppState>()
                    .toggleDarkMode(value);
              },
            ),
          ),

          const SizedBox(height: 20),

          // TOMBOL KELUAR
          OutlinedButton.icon(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
                (_) => false,
              );
            },

            icon: const Icon(Icons.logout),
            label: const Text('Keluar'),
          ),
        ],
      ),
    );
  }
}

// WIDGET INFORMASI PROFIL
class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _ProfileItem({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: EdgeInsets.zero,

      leading: Icon(
        icon,
        color: colors.primary,
      ),

      title: Text(
        title,
        style: TextStyle(
          fontSize: 11,
          color: colors.onSurfaceVariant,
        ),
      ),

      subtitle: Text(
        value,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

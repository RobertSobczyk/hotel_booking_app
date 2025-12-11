import 'package:flutter/material.dart';
import 'package:hotel_booking_app/core/constants/app_colors.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account'),
        backgroundColor: AppColors.appBarBackground,
        foregroundColor: AppColors.textOnPrimary,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.primary,
                    child: Icon(Icons.person, size: 50, color: AppColors.textOnPrimary),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'John Doe',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'john.doe@example.com',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.edit),
                    label: const Text('Edit Profile'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.buttonPrimary,
                      foregroundColor: AppColors.textOnButton,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Account sections
            _buildSection(
              'Account Settings',
              [
                _buildListTile(Icons.person_outline, 'Personal Information', () {}),
                _buildListTile(Icons.lock_outline, 'Change Password', () {}),
                _buildListTile(Icons.notifications_outlined, 'Notifications', () {}),
                _buildListTile(Icons.language, 'Language', () {}),
              ],
            ),
            const SizedBox(height: 16),

            _buildSection(
              'Preferences',
              [
                _buildListTile(Icons.credit_card, 'Payment Methods', () {}),
                _buildListTile(Icons.location_on_outlined, 'Saved Addresses', () {}),
                _buildListTile(Icons.privacy_tip_outlined, 'Privacy', () {}),
              ],
            ),
            const SizedBox(height: 16),

            _buildSection(
              'Support',
              [
                _buildListTile(Icons.help_outline, 'Help Center', () {}),
                _buildListTile(Icons.description_outlined, 'Terms & Conditions', () {}),
                _buildListTile(Icons.info_outline, 'About', () {}),
              ],
            ),
            const SizedBox(height: 24),

            // Logout button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textSecondary,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            border: Border(
              top: BorderSide(color: AppColors.divider),
              bottom: BorderSide(color: AppColors.divider),
            ),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildListTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(
        title,
        style: TextStyle(color: AppColors.textPrimary),
      ),
      trailing: Icon(Icons.chevron_right, color: AppColors.iconInactive),
      onTap: onTap,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:glow_care/features/auth/presentation%20layer/screen/home.dart';
import 'package:glow_care/features/auth/presentation%20layer/screen/profile.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
 
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}
 
class _SettingsScreenState extends State<SettingsScreen> {
  int _selectedNav = 3;
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
 
  void _navigate(int index) {
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ProfileScreen()),
      );
    } else {
      setState(() => _selectedNav = index);
    }
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6F0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDF6F0),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.shopping_bag_outlined, color: Color(0xFF2C1A1A)),
          onPressed: () {},
        ),
        title: const Text(
          'Glow Care',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2C1A1A),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.eco_outlined, color: Color(0xFF2C1A1A)),
            onPressed: () {},
          ),
        ],
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              const Text(
                'الإعدادات',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2C1A1A),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'تخصيص تجربتك مع جلو كير',
                style: TextStyle(fontSize: 13, color: Color(0xFF9A7A7A)),
              ),
              const SizedBox(height: 24),
              _buildSection(
                title: 'التفضيلات العامة',
                children: [
                  _buildToggleRow(
                    icon: Icons.notifications_outlined,
                    label: 'التنبيهات',
                    value: _notificationsEnabled,
                    onChanged: (val) =>
                        setState(() => _notificationsEnabled = val),
                  ),
                  _buildDivider(),
                  _buildToggleRow(
                    icon: Icons.dark_mode_outlined,
                    label: 'الوضع الداكن',
                    value: _darkModeEnabled,
                    onChanged: (val) =>
                        setState(() => _darkModeEnabled = val),
                  ),
                  _buildDivider(),
                  _buildArrowRow(
                    icon: Icons.language_outlined,
                    label: 'تغيير اللغة',
                    trailing: 'العربية',
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _buildSection(
                title: 'عن جلو كير',
                children: [
                  _buildArrowRow(
                    icon: Icons.info_outline,
                    label: 'عن التطبيق',
                    onTap: () {},
                  ),
                  _buildDivider(),
                  _buildArrowRow(
                    icon: Icons.shield_outlined,
                    label: 'سياسة الخصوصية',
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _buildActionCard(
                      icon: Icons.share_outlined,
                      label: 'شارك التطبيق',
                      sublabel: 'مع صديقاتك',
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildActionCard(
                      icon: Icons.help_outline,
                      label: 'هل تحتاج مساعدة؟',
                      sublabel: 'تواصل معنا',
                      onTap: () {},
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }
 
  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10, right: 4),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF9A7A7A),
              ),
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
 
  Widget _buildToggleRow({
    required IconData icon,
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFFC97A84),
            activeTrackColor: const Color(0xFFF3E8E8),
            inactiveThumbColor: Colors.grey.shade400,
            inactiveTrackColor: Colors.grey.shade200,
          ),
          Row(
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF2C1A1A),
                ),
              ),
              const SizedBox(width: 10),
              Icon(icon, size: 20, color: const Color(0xFFC97A84)),
            ],
          ),
        ],
      ),
    );
  }
 
  Widget _buildArrowRow({
    required IconData icon,
    required String label,
    String? trailing,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.chevron_left_rounded,
                  size: 20,
                  color: Color(0xFF9A7A7A),
                ),
                if (trailing != null) ...[
                  const SizedBox(width: 4),
                  Text(
                    trailing,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF9A7A7A),
                    ),
                  ),
                ],
              ],
            ),
            Row(
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF2C1A1A),
                  ),
                ),
                const SizedBox(width: 10),
                Icon(icon, size: 20, color: const Color(0xFFC97A84)),
              ],
            ),
          ],
        ),
      ),
    );
  }
 
  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: Colors.grey.shade100,
      indent: 16,
      endIndent: 16,
    );
  }
 
  Widget _buildActionCard({
    required IconData icon,
    required String label,
    required String sublabel,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF3E8E8),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 20, color: const Color(0xFFC97A84)),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2C1A1A),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              sublabel,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF9A7A7A),
              ),
            ),
          ],
        ),
      ),
    );
  }
 
  Widget _buildBottomNav() {
    final items = [
      {'icon': Icons.home_rounded, 'label': 'الرئيسية'},
      {'icon': Icons.store_outlined, 'label': 'المنجر'},
      {'icon': Icons.person_outline, 'label': 'حسابي'},
      {'icon': Icons.settings_outlined, 'label': 'الإعدادات'},
    ];
 
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.07),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(items.length, (i) {
                final selected = _selectedNav == i;
                return GestureDetector(
                  onTap: () => _navigate(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0xFFC97A84)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          items[i]['icon'] as IconData,
                          size: 20,
                          color: selected
                              ? Colors.white
                              : const Color(0xFF9A7A7A),
                        ),
                        if (selected) ...[
                          const SizedBox(width: 6),
                          Text(
                            items[i]['label'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
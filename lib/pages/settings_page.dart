import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
          color: themeProvider.backgroundColor,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Appearance',
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: themeProvider.primaryColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Customize the look and feel of your application',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: const Color(0xFF8B8B8B),
                  ),
                ),
                const SizedBox(height: 32),

                // Theme Selection
                Text(
                  'Theme',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: themeProvider.primaryColor,
                  ),
                ),
                const SizedBox(height: 16),

                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.8,
                  children: [
                    _buildThemeCard(
                      context,
                      themeProvider,
                      'golden',
                      'Golden',
                      const Color(0xFFD4A574),
                      const Color(0xFFE89A3C),
                      Icons.auto_awesome_rounded,
                    ),
                    _buildThemeCard(
                      context,
                      themeProvider,
                      'blue',
                      'Ocean Blue',
                      const Color(0xFF4A9EFF),
                      const Color(0xFF1E88E5),
                      Icons.water_drop_rounded,
                    ),
                    _buildThemeCard(
                      context,
                      themeProvider,
                      'purple',
                      'Purple Dream',
                      const Color(0xFFB794F6),
                      const Color(0xFF9F7AEA),
                      Icons.nightlight_round,
                    ),
                    _buildThemeCard(
                      context,
                      themeProvider,
                      'green',
                      'Forest Green',
                      const Color(0xFF68D391),
                      const Color(0xFF48BB78),
                      Icons.eco_rounded,
                    ),
                    _buildThemeCard(
                      context,
                      themeProvider,
                      'red',
                      'Ruby Red',
                      const Color(0xFFFC8181),
                      const Color(0xFFF56565),
                      Icons.local_fire_department_rounded,
                    ),
                    _buildThemeCard(
                      context,
                      themeProvider,
                      'pink',
                      'Rose Pink',
                      const Color(0xFFF687B3),
                      const Color(0xFFED64A6),
                      Icons.favorite_rounded,
                    ),
                    _buildThemeCard(
                      context,
                      themeProvider,
                      'cyan',
                      'Aqua Cyan',
                      const Color(0xFF4FD1C5),
                      const Color(0xFF38B2AC),
                      Icons.waves_rounded,
                    ),
                    _buildThemeCard(
                      context,
                      themeProvider,
                      'orange',
                      'Sunset Orange',
                      const Color(0xFFFBD38D),
                      const Color(0xFFF6AD55),
                      Icons.wb_sunny_rounded,
                    ),
                    _buildThemeCard(
                      context,
                      themeProvider,
                      'indigo',
                      'Deep Indigo',
                      const Color(0xFF7C3AED),
                      const Color(0xFF6366F1),
                      Icons.stars_rounded,
                    ),
                  ],
                ),

                const SizedBox(height: 48),

                // About Section
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: themeProvider.cardColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: themeProvider.primaryColor.withOpacity(0.2),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.info_outline_rounded,
                            color: themeProvider.primaryColor,
                            size: 24,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'About',
                            style: GoogleFonts.inter(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: themeProvider.primaryColor,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _buildInfoRow('Application', 'E-Library Manager'),
                      _buildInfoRow('Version', '1.0.0'),
                      _buildInfoRow('Developer', 'Leung Chi'),
                      _buildInfoRow('Student ID', '230313584'),
                      const SizedBox(height: 16),
                      Text(
                        'A modern web application for managing your digital book collection with MySQL database integration.',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          color: const Color(0xFF8B8B8B),
                          height: 1.5,
                        ),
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

  Widget _buildThemeCard(
    BuildContext context,
    ThemeProvider themeProvider,
    String themeKey,
    String themeName,
    Color primaryColor,
    Color secondaryColor,
    IconData icon,
  ) {
    final isSelected = themeProvider.currentTheme == themeKey;

    return InkWell(
      onTap: () => themeProvider.setTheme(themeKey),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: themeProvider.cardColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? primaryColor : primaryColor.withOpacity(0.2),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor, secondaryColor],
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    themeName,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: primaryColor,
                    ),
                  ),
                  if (isSelected)
                    Text(
                      'Active',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: const Color(0xFF8B8B8B),
                      ),
                    ),
                ],
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle_rounded,
                color: primaryColor,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: const Color(0xFF8B8B8B),
              ),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: const Color(0xFFD4A574),
            ),
          ),
        ],
      ),
    );
  }
}

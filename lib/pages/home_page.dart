import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../main.dart';
import '../services/sponsor_service.dart';
import '../models/sponsor.dart';
import '../widgets/login_dialog.dart';
import '../providers/user_provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final SponsorService _sponsorService = SponsorService();
  List<Sponsor> _sponsors = [];
  bool _isLoadingSponsors = true;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  // Dark theme colors - matching Chatty design
  static const Color darkBg = Color(0xFF0D0D0D);
  static const Color cardBg = Color(0xFF1C1C1C);
  static const Color accentGold = Color(0xFFD4A574);
  static const Color accentOrange = Color(0xFFE89A3C);
  static const Color textPrimary = Color(0xFFD4A574);
  static const Color textSecondary = Color(0xFF8B8B8B);
  static const Color inputBorder = Color(0xFF3A3A3A);

  @override
  void initState() {
    super.initState();
    _loadSponsors();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _loadSponsors() async {
    try {
      final sponsors = await _sponsorService.getSponsors();
      if (mounted) {
        setState(() {
          _sponsors = sponsors;
          _isLoadingSponsors = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingSponsors = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: darkBg,
      child: SingleChildScrollView(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            children: [
              _buildAuthBanner(), // 新增：醒目的登录/注册横幅
              _buildHeader(),
              _buildFeatureCards(),
              _buildSponsorsSection(),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  // 醒目的登录/注册横幅
  Widget _buildAuthBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            accentGold.withOpacity(0.2),
            accentOrange.withOpacity(0.2),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border(
          bottom: BorderSide(
            color: accentGold.withOpacity(0.3),
            width: 2,
          ),
        ),
      ),
      child: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          if (userProvider.isLoggedIn) {
            // 已登录 - 显示欢迎信息和用户信息框
            final user = userProvider.currentUser!;
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // 欢迎文字
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🎉 Welcome Back, ${user.username}!',
                          style: GoogleFonts.inter(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: accentGold,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'You are successfully logged in',
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            color: textSecondary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 48),
                    // 用户信息框
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            accentGold.withOpacity(0.2),
                            accentOrange.withOpacity(0.2),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: accentGold,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        children: [
                          // 头像
                          user.avatar != null && user.avatar!.isNotEmpty
                              ? CircleAvatar(
                                  radius: 32,
                                  backgroundImage: NetworkImage(user.avatar!),
                                  backgroundColor: Colors.white,
                                )
                              : CircleAvatar(
                                  radius: 32,
                                  backgroundColor: accentGold,
                                  child: Icon(
                                    Icons.person_rounded,
                                    size: 40,
                                    color: Colors.black,
                                  ),
                                ),
                          const SizedBox(width: 20),
                          // 用户信息
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user.username,
                                style: GoogleFonts.inter(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900,
                                  color: accentGold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                user.email,
                                style: GoogleFonts.inter(
                                  fontSize: 16,
                                  color: textSecondary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: accentGold.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  '✓ Logged In',
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: accentGold,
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
                const SizedBox(height: 24),
                // Logout 按钮
                ElevatedButton.icon(
                  onPressed: () {
                    userProvider.logout();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '👋 Logged out successfully',
                          style: GoogleFonts.inter(fontWeight: FontWeight.w600),
                        ),
                        backgroundColor: accentOrange,
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  icon: const Icon(Icons.logout_rounded, size: 24),
                  label: Text(
                    'LOGOUT',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 16),
                    backgroundColor: Colors.red.shade600,
                    foregroundColor: Colors.white,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            );
          } else {
            // 未登录 - 显示登录注册按钮
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 提示文字
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '🎯 Welcome to E-Library',
                      style: GoogleFonts.inter(
                        fontSize: 28,
                        fontWeight: FontWeight.w900,
                        color: accentGold,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Login or Register to access all features',
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        color: textSecondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 48),
                // 登录按钮
                ElevatedButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => const LoginDialog(),
                    );
                  },
                  icon: const Icon(Icons.login_rounded, size: 24),
                  label: Text(
                    'LOGIN',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 16),
                    backgroundColor: accentGold,
                    foregroundColor: Colors.black,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // 注册按钮
                ElevatedButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => const RegisterDialog(),
                    );
                  },
                  icon: const Icon(Icons.person_add_rounded, size: 24),
                  label: Text(
                    'REGISTER',
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 16),
                    backgroundColor: accentOrange,
                    foregroundColor: Colors.white,
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      child: Column(
        children: [
          // Logo/Icon - minimal like Chatty
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(color: accentGold, width: 2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.menu_book_rounded,
              size: 40,
              color: accentGold,
            ),
          ),
          const SizedBox(height: 50),

          // Welcome Text - matching Chatty style
          Text(
            'Welcome Back',
            style: GoogleFonts.inter(
              fontSize: 42,
              fontWeight: FontWeight.w400,
              color: accentGold,
              letterSpacing: 0.5,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            'Manage your digital book collection',
            style: GoogleFonts.inter(
              fontSize: 16,
              color: textSecondary,
              fontWeight: FontWeight.w300,
              letterSpacing: 0.3,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCards() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final crossAxisCount = constraints.maxWidth > 900 ? 3 : 1;
          return GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 24,
            crossAxisSpacing: 24,
            childAspectRatio: 1.2,
            children: [
              _buildFeatureCard(
                icon: Icons.add_circle_outline_rounded,
                title: 'Add Books',
                description: 'Expand your digital library',
                onTap: () => _navigateToPage(context, 1),
              ),
              _buildFeatureCard(
                icon: Icons.library_books_outlined,
                title: 'View Collection',
                description: 'Browse all your books',
                onTap: () => _navigateToPage(context, 2),
              ),
              _buildFeatureCard(
                icon: Icons.edit_note_rounded,
                title: 'Manage',
                description: 'Edit and organize books',
                onTap: () => _navigateToPage(context, 2),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: accentGold.withOpacity(0.15),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 48,
            color: accentGold,
          ),
          const SizedBox(height: 24),
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: accentGold,
              letterSpacing: 0.3,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: GoogleFonts.inter(
              fontSize: 13,
              color: textSecondary,
              fontWeight: FontWeight.w300,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          // Orange button like Chatty's "Sign in" button
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: accentOrange,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Open',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF1A1A1A),
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSponsorsSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accentOrange.withOpacity(0.3), width: 1),
        boxShadow: [
          BoxShadow(
            color: accentOrange.withOpacity(0.1),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.favorite_rounded,
                color: accentOrange,
                size: 28,
              ),
              const SizedBox(width: 12),
              Text(
                'Our Generous Sponsors',
                style: GoogleFonts.inter(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  color: textPrimary,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Thank you to these amazing people for donating books to our e-library',
            style: GoogleFonts.inter(
              fontSize: 15,
              color: textSecondary,
              fontWeight: FontWeight.w300,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          _isLoadingSponsors
              ? const Center(
                  child: CircularProgressIndicator(
                    color: accentGold,
                  ),
                )
              : _sponsors.isEmpty
                  ? Text(
                      'No sponsors to display',
                      style: GoogleFonts.inter(color: textSecondary),
                    )
                  : Column(
                      children: _sponsors.map((sponsor) {
                        return _buildSponsorCard(sponsor);
                      }).toList(),
                    ),
        ],
      ),
    );
  }

  Widget _buildSponsorCard(Sponsor sponsor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: darkBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentGold.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: accentGold.withOpacity(0.1),
                  shape: BoxShape.circle,
                  border: Border.all(color: accentGold.withOpacity(0.3)),
                ),
                child: const Icon(
                  Icons.person_rounded,
                  color: accentGold,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sponsor.name,
                      style: GoogleFonts.inter(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.business_rounded,
                          size: 14,
                          color: textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            sponsor.company,
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              color: textSecondary,
                              fontWeight: FontWeight.w400,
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
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: accentOrange.withOpacity(0.05),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: accentOrange.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.format_quote_rounded,
                  color: accentOrange,
                  size: 18,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    sponsor.catchPhrase,
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                      color: textSecondary,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(
                Icons.location_city_rounded,
                size: 14,
                color: accentGold,
              ),
              const SizedBox(width: 6),
              Text(
                sponsor.city,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  color: textSecondary,
                ),
              ),
              const SizedBox(width: 20),
              const Icon(
                Icons.language_rounded,
                size: 14,
                color: accentGold,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  sponsor.website,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: accentGold,
                    decoration: TextDecoration.underline,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Divider(color: accentGold.withOpacity(0.2)),
          const SizedBox(height: 20),
          Text(
            'Use the menu button to navigate between pages',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: textSecondary,
              fontWeight: FontWeight.w300,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  void _navigateToPage(BuildContext context, int pageIndex) {
    final navState = MainNavigationPage.of(context);
    navState?.navigateToPage(pageIndex);
  }
}

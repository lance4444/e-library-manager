import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/book_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/user_provider.dart';
import 'pages/home_page.dart';
import 'pages/add_book_page.dart';
import 'pages/enhanced_books_page.dart';
import 'pages/simple_profile_page.dart';
import 'pages/settings_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'widgets/login_dialog.dart';
import 'test_api_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => BookProvider()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => UserProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'E-Library Manager',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              colorScheme: ColorScheme.dark(
                primary: themeProvider.primaryColor,
                secondary: themeProvider.secondaryColor,
                background: themeProvider.backgroundColor,
                surface: themeProvider.cardColor,
              ),
              scaffoldBackgroundColor: themeProvider.backgroundColor,
              useMaterial3: true,
            ),
            initialRoute: '/home', // 主页
            routes: {
              '/login': (context) => const LoginPage(),
              '/register': (context) => const RegisterPage(),
              '/home': (context) => const MainNavigationPage(),
              '/test': (context) => const TestApiPage(),
            },
          );
        },
      ),
    );
  }
}

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();

  static _MainNavigationPageState? of(BuildContext context) {
    return context.findAncestorStateOfType<_MainNavigationPageState>();
  }
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // 加载保存的用户登录状态
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<UserProvider>(context, listen: false).loadUser();
    });
  }

  final List<Widget> _pages = [
    const HomePage(),
    const AddBookPage(),
    const EnhancedBooksPage(),
    const SimpleProfilePage(),
    const SettingsPage(),
  ];

  final List<String> _pageTitles = [
    'E-Library',
    'Add New Book',
    'All Books',
    'My Profile',
    'Settings',
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context); // Close drawer after selection
  }

  void navigateToPage(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<Widget>? _buildAppBarActions() {
    if (_selectedIndex == 2) {
      // All Books page - show refresh button
      return [
        IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: () {
            Provider.of<BookProvider>(context, listen: false).fetchBooks();
          },
          tooltip: 'Refresh',
        ),
      ];
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: Row(
        children: [
          // Sidebar like Chatty
          _buildSidebar(),
          // Main content area
          Expanded(
            child: Column(
              children: [
                _buildTopBar(),
                Expanded(child: _pages[_selectedIndex]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
          constraints: const BoxConstraints(minHeight: 80),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            color: themeProvider.cardColor,
            border: Border(
              bottom: BorderSide(
                color: themeProvider.primaryColor.withOpacity(0.1),
                width: 1,
              ),
            ),
          ),
          child: Row(
            children: [
              // Page title on left
              Text(
                _pageTitles[_selectedIndex],
                style: TextStyle(
                  color: themeProvider.primaryColor,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              // 学生信息 - 中间位置，大尺寸
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      themeProvider.primaryColor.withOpacity(0.2),
                      themeProvider.secondaryColor.withOpacity(0.2),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: themeProvider.primaryColor,
                    width: 2,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.school_rounded,
                      color: themeProvider.primaryColor,
                      size: 32,
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Name: Leung Chi',
                          style: TextStyle(
                            color: themeProvider.primaryColor,
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Student ID: 230313584',
                          style: TextStyle(
                            color: themeProvider.primaryColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Settings on right
              IconButton(
                icon: Icon(
                  Icons.settings_outlined,
                  color: themeProvider.primaryColor,
                  size: 32,
                ),
                onPressed: () => navigateToPage(4),
                tooltip: 'Settings',
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSidebar() {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
          width: 280,
          decoration: BoxDecoration(
            color: themeProvider.cardColor,
            border: Border(
              right: BorderSide(
                color: themeProvider.primaryColor.withOpacity(0.1),
                width: 1,
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo/Brand like Chatty
              Container(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: themeProvider.primaryColor,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.menu_book_rounded,
                        color: themeProvider.primaryColor,
                        size: 36,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'E-Library',
                      style: TextStyle(
                        color: themeProvider.primaryColor,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                color: themeProvider.primaryColor.withOpacity(0.1),
                height: 1,
              ),
              const SizedBox(height: 16),
              // Navigation items
              _buildNavItem(
                icon: Icons.home_outlined,
                selectedIcon: Icons.home_rounded,
                label: 'Home',
                index: 0,
                themeProvider: themeProvider,
              ),
              _buildNavItem(
                icon: Icons.add_circle_outline,
                selectedIcon: Icons.add_circle_rounded,
                label: 'Add Book',
                index: 1,
                themeProvider: themeProvider,
              ),
              _buildNavItem(
                icon: Icons.library_books_outlined,
                selectedIcon: Icons.library_books_rounded,
                label: 'All Books',
                index: 2,
                themeProvider: themeProvider,
              ),
              _buildNavItem(
                icon: Icons.person_outline,
                selectedIcon: Icons.person_rounded,
                label: 'My Profile',
                index: 3,
                themeProvider: themeProvider,
              ),
              const SizedBox(height: 8),
              Divider(
                color: themeProvider.primaryColor.withOpacity(0.1),
                height: 1,
              ),
              const SizedBox(height: 8),
              _buildNavItem(
                icon: Icons.settings_outlined,
                selectedIcon: Icons.settings_rounded,
                label: 'Settings',
                index: 4,
                themeProvider: themeProvider,
              ),
              const Spacer(),
              // Login/Register Button
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ElevatedButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => const LoginDialog(),
                    );
                  },
                  icon: const Icon(Icons.login),
                  label: const Text('Login / Register'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: themeProvider.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Footer like Chatty
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Divider(
                      color: themeProvider.primaryColor.withOpacity(0.1),
                      height: 1,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '© 2024 E-Library Manager',
                      style: TextStyle(
                        color: const Color(0xFF8B8B8B),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Version 1.0.0',
                      style: TextStyle(
                        color: const Color(0xFF8B8B8B),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required IconData selectedIcon,
    required String label,
    required int index,
    required ThemeProvider themeProvider,
  }) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () => navigateToPage(index),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isSelected
              ? themeProvider.primaryColor.withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isSelected
              ? Border.all(
                  color: themeProvider.primaryColor.withOpacity(0.4),
                  width: 1.5,
                )
              : null,
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? selectedIcon : icon,
              color: isSelected
                  ? themeProvider.primaryColor
                  : const Color(0xFF8B8B8B),
              size: 28,
            ),
            const SizedBox(width: 16),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? themeProvider.primaryColor
                    : const Color(0xFF8B8B8B),
                fontSize: 20,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOldDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade700, Colors.blue.shade400],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Icon(
                  Icons.library_books,
                  size: 64,
                  color: Colors.white,
                ),
                const SizedBox(height: 8),
                const Text(
                  'E-Library Manager',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Manage your books',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Colors.blue),
            title: const Text('Home'),
            selected: _selectedIndex == 0,
            selectedTileColor: Colors.blue.withOpacity(0.1),
            onTap: () => _onItemTapped(0),
          ),
          ListTile(
            leading: const Icon(Icons.add_circle, color: Colors.blue),
            title: const Text('Add Book'),
            selected: _selectedIndex == 1,
            selectedTileColor: Colors.blue.withOpacity(0.1),
            onTap: () => _onItemTapped(1),
          ),
          ListTile(
            leading: const Icon(Icons.list_alt, color: Colors.blue),
            title: const Text('All Books'),
            selected: _selectedIndex == 2,
            selectedTileColor: Colors.blue.withOpacity(0.1),
            onTap: () => _onItemTapped(2),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline, color: Colors.grey),
            title: const Text('About'),
            onTap: () {
              Navigator.pop(context);
              showAboutDialog(
                context: context,
                applicationName: 'E-Library Manager',
                applicationVersion: '1.0.0',
                applicationIcon: const Icon(
                  Icons.library_books,
                  size: 48,
                  color: Colors.blue,
                ),
                children: [
                  const Text(
                    'A web application for managing your e-library collection with MySQL database integration.',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

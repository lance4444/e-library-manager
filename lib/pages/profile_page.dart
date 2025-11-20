import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../providers/theme_provider.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _picker = ImagePicker();
  bool _isUploading = false;

  Future<void> _pickAndUploadAvatar() async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    if (!userProvider.isLoggedIn) return;

    try {
      // Pick image
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );

      if (image == null) return;

      setState(() => _isUploading = true);

      // Upload to server
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('${AuthService.PHP_SERVER}/auth/upload_avatar.php'),
      );

      request.fields['user_id'] = userProvider.currentUser!.id.toString();
      request.files
          .add(await http.MultipartFile.fromPath('avatar', image.path));

      final response = await request.send();
      final responseData = await response.stream.bytesToString();

      setState(() => _isUploading = false);

      if (response.statusCode == 200) {
        // Parse response and update user
        final data = responseData;
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('✅ Avatar updated successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
        // Refresh user data
        // You might want to add a method to refresh user info
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to upload avatar: $responseData')),
          );
        }
      }
    } catch (e) {
      setState(() => _isUploading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    if (!userProvider.isLoggedIn) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.person_off,
              size: 64,
              color: themeProvider.primaryColor.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'Please login to view your profile',
              style: TextStyle(
                color: themeProvider.primaryColor,
                fontSize: 18,
              ),
            ),
          ],
        ),
      );
    }

    final user = userProvider.currentUser!;

    return Scaffold(
      backgroundColor: themeProvider.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    themeProvider.primaryColor,
                    themeProvider.secondaryColor,
                  ],
                ),
              ),
              child: Column(
                children: [
                  // Avatar
                  Stack(
                    children: [
                      CircleAvatar(
                        radius: 60,
                        backgroundImage: user.avatar != null
                            ? NetworkImage(user.avatar!)
                            : null,
                        backgroundColor: Colors.white,
                        child: user.avatar == null
                            ? Text(
                                user.username[0].toUpperCase(),
                                style: TextStyle(
                                  fontSize: 48,
                                  color: themeProvider.primaryColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            : null,
                      ),
                      if (_isUploading)
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: InkWell(
                          onTap: _isUploading ? null : _pickAndUploadAvatar,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: themeProvider.secondaryColor,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: const Icon(
                              Icons.camera_alt,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Username
                  Text(
                    user.username,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Email
                  Text(
                    user.email,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // User ID
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'ID: ${user.id}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Profile Info Cards
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Account Info Card
                  _buildInfoCard(
                    themeProvider,
                    'Account Information',
                    [
                      _buildInfoRow(
                        themeProvider,
                        Icons.person,
                        'Username',
                        user.username,
                      ),
                      _buildInfoRow(
                        themeProvider,
                        Icons.email,
                        'Email',
                        user.email,
                      ),
                      _buildInfoRow(
                        themeProvider,
                        Icons.badge,
                        'User ID',
                        user.id.toString(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Actions Card
                  _buildInfoCard(
                    themeProvider,
                    'Actions',
                    [
                      ListTile(
                        leading: Icon(
                          Icons.camera_alt,
                          color: themeProvider.primaryColor,
                        ),
                        title: Text(
                          'Change Avatar',
                          style: TextStyle(color: themeProvider.primaryColor),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: themeProvider.primaryColor.withOpacity(0.5),
                          size: 16,
                        ),
                        onTap: _pickAndUploadAvatar,
                      ),
                      Divider(
                        color: themeProvider.primaryColor.withOpacity(0.2),
                      ),
                      ListTile(
                        leading: Icon(
                          Icons.lock,
                          color: themeProvider.primaryColor,
                        ),
                        title: Text(
                          'Change Password',
                          style: TextStyle(color: themeProvider.primaryColor),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: themeProvider.primaryColor.withOpacity(0.5),
                          size: 16,
                        ),
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Coming soon!'),
                            ),
                          );
                        },
                      ),
                      Divider(
                        color: themeProvider.primaryColor.withOpacity(0.2),
                      ),
                      ListTile(
                        leading: const Icon(
                          Icons.logout,
                          color: Colors.red,
                        ),
                        title: const Text(
                          'Logout',
                          style: TextStyle(color: Colors.red),
                        ),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.red.withOpacity(0.5),
                          size: 16,
                        ),
                        onTap: () {
                          userProvider.logout();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('👋 Logged out successfully'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    ThemeProvider themeProvider,
    String title,
    List<Widget> children,
  ) {
    return Card(
      color: themeProvider.cardColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: themeProvider.primaryColor.withOpacity(0.2),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: themeProvider.primaryColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(
    ThemeProvider themeProvider,
    IconData icon,
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(
            icon,
            color: themeProvider.primaryColor,
            size: 20,
          ),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: TextStyle(
              color: themeProvider.primaryColor.withOpacity(0.7),
              fontSize: 14,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: themeProvider.primaryColor,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

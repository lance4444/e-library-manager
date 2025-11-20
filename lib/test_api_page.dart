import 'package:flutter/material.dart';
import 'services/auth_service.dart';

class TestApiPage extends StatefulWidget {
  const TestApiPage({super.key});

  @override
  State<TestApiPage> createState() => _TestApiPageState();
}

class _TestApiPageState extends State<TestApiPage> {
  final _authService = AuthService();
  String _result = '';
  bool _isLoading = false;

  Future<void> _testRegister() async {
    setState(() {
      _isLoading = true;
      _result = 'Testing register...';
    });

    try {
      final user = await _authService.register(
        username: 'fluttertest',
        email: 'flutter@test.com',
        password: '123456',
      );

      setState(() {
        if (user != null) {
          _result =
              'SUCCESS!\nUser: ${user.username}\nEmail: ${user.email}\nID: ${user.id}';
        } else {
          _result = 'FAILED: User is null';
        }
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _result = 'ERROR: $e';
        _isLoading = false;
      });
    }
  }

  Future<void> _testLogin() async {
    setState(() {
      _isLoading = true;
      _result = 'Testing login...';
    });

    try {
      final user = await _authService.login(
        username: 'testuser',
        password: 'password123',
      );

      setState(() {
        if (user != null) {
          _result =
              'SUCCESS!\nUser: ${user.username}\nEmail: ${user.email}\nID: ${user.id}';
        } else {
          _result = 'FAILED: User is null';
        }
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _result = 'ERROR: $e';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Test API'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'API Test Page',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _isLoading ? null : _testRegister,
                child: const Text('Test Register'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _isLoading ? null : _testLogin,
                child: const Text('Test Login'),
              ),
              const SizedBox(height: 32),
              if (_isLoading)
                const CircularProgressIndicator()
              else
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _result.isEmpty ? 'Click a button to test' : _result,
                    style: const TextStyle(fontFamily: 'monospace'),
                  ),
                ),
              const SizedBox(height: 32),
              const Text(
                'Check Console (F12) for detailed logs',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

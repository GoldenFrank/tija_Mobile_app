import 'package:flutter/material.dart';
import '../../core/utils/sha_key_helper.dart';

class ShaKeyScreen extends StatefulWidget {
  const ShaKeyScreen({super.key});

  @override
  State<ShaKeyScreen> createState() => _ShaKeyScreenState();
}

class _ShaKeyScreenState extends State<ShaKeyScreen> {
  String? _sha1;
  String? _sha256;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadShaKeys();
  }

  Future<void> _loadShaKeys() async {
    final sha1 = await ShaKeyHelper.getSha1();
    final sha256 = await ShaKeyHelper.getSha256();

    if (mounted) {
      setState(() {
        _sha1 = sha1;
        _sha256 = sha256;
        _isLoading = false;
      });
    }
  }

  void _copySha1() {
    if (_sha1 != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('SHA-1 copied to clipboard')),
      );
    }
  }

  void _copySha256() {
    if (_sha256 != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('SHA-256 copied to clipboard')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firebase SHA Keys'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'SHA-1 Key',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SelectableText(
                          _sha1 ?? 'Not available',
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton.icon(
                          onPressed: _copySha1,
                          icon: const Icon(Icons.copy),
                          label: const Text('Copy SHA-1'),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.blue[200]!),
                          ),
                          child: const Text(
                            'Add this SHA-1 key to your Firebase project settings under Android app configuration.',
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'SHA-256 Key',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SelectableText(
                          _sha256 ?? 'Not available',
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton.icon(
                          onPressed: _copySha256,
                          icon: const Icon(Icons.copy),
                          label: const Text('Copy SHA-256'),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.blue[200]!),
                          ),
                          child: const Text(
                            'SHA-256 key is used for Google Play app signing.',
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Steps to Add SHA Key to Firebase:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _buildStep(
                          '1',
                          'Go to Firebase Console (console.firebase.google.com)',
                        ),
                        _buildStep(
                          '2',
                          'Select your project: tija-app-797fe',
                        ),
                        _buildStep(
                          '3',
                          'Navigate to Project Settings (gear icon)',
                        ),
                        _buildStep(
                          '4',
                          'Go to the "Your apps" section',
                        ),
                        _buildStep(
                          '5',
                          'Find your Android app and click on it',
                        ),
                        _buildStep(
                          '6',
                          'Scroll down to "SHA certificate fingerprints"',
                        ),
                        _buildStep(
                          '7',
                          'Click "Add fingerprint" and paste the SHA-1 key above',
                        ),
                        _buildStep(
                          '8',
                          'Click "Save" and download the updated google-services.json',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildStep(String number, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.blue,
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Privacy Policy',
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader('PRIVACY POLICY FOR Tija Financial'),
            const SizedBox(height: 8),
            _buildText('Effective Date: February 6, 2026'),
            _buildText('Last Updated: February 6, 2026'),
            const SizedBox(height: 24),

            _buildSectionTitle('1. Introduction and Commitment to Privacy'),
            _buildText(
              'Tija Financial ("we," "us," or "our") is committed to protecting the privacy of our users ("you" or "customer"). This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our expense tracking app in Kenya, in compliance with the Kenya Data Protection Act, 2019.\n\nBy using Tija Financial, you consent to the data practices described in this policy.',
            ),

            _buildSectionTitle('2. Information We Collect'),
            _buildText(
              'To provide you with expense tracking services, we may collect the following data:',
            ),
            _buildBulletPoint(
              'Account Information: Name, phone number, email address, and Profile Photo.',
            ),
            _buildBulletPoint(
              'Financial Data: Income/expense details, categories, and transaction amounts.',
            ),
            _buildBulletPoint(
              'M-PESA/Bank SMS Data: If you enable automated tracking, we may read SMS notifications from M-PESA or banks to categorize transactions automatically. We only read relevant financial messages.',
            ),
            _buildBulletPoint(
              'Receipt Data: Photos of receipts if you choose to attach them.',
            ),
            _buildBulletPoint(
              'Technical Data: IP address, device model, operating system, and App usage logs.',
            ),

            _buildSectionTitle('3. Lawful Basis for Processing'),
            _buildText(
              'We process your personal data based on the following grounds:',
            ),
            _buildBulletPoint(
              'Consent: You have provided explicit consent for us to track your expenses and analyze SMS data.',
            ),
            _buildBulletPoint(
              'Performance of a Contract: To provide the app\'s functionality.',
            ),
            _buildBulletPoint(
              'Compliance with Law: To comply with obligations regarding fraud prevention or reporting.',
            ),

            _buildSectionTitle('4. How We Use Your Information'),
            _buildText('We use your information for the following purposes:'),
            _buildBulletPoint(
              'To enable you to track, categorize, and analyze your spending.',
            ),
            _buildBulletPoint(
              'To create budget reports and financial insights.',
            ),
            _buildBulletPoint(
              'To secure your account and prevent fraudulent transactions.',
            ),
            _buildBulletPoint('To provide customer support.'),

            _buildSectionTitle('5. Data Retention'),
            _buildText(
              'We will retain your personal data only for as long as necessary to fulfil the purposes for which it was collected, or to comply with legal, tax, or accounting requirements. As per Kenyan regulations, we may retain transaction data for up to seven years.',
            ),

            _buildSectionTitle('6. Sharing of Information'),
            _buildText(
              'We do not sell your personal data. We may share your information only in the following scenarios:',
            ),
            _buildBulletPoint(
              'Service Providers: Trusted partners who assist in operating our app, under strict confidentiality agreements.',
            ),
            _buildBulletPoint(
              'Legal Requirements: If required by law enforcement, government officials, or the Office of the Data Protection Commissioner (ODPC) in Kenya.',
            ),

            _buildSectionTitle('7. Data Security'),
            _buildText(
              'We implement strong technical and organizational security measures—such as encryption and secure servers—to protect your data from unauthorized access, loss, or misuse. If you use an "offline-only" version, your data is stored locally on your device, and you are responsible for securing your phone.',
            ),

            _buildSectionTitle(
              '8. Your Data Protection Rights (Data Subject Rights)',
            ),
            _buildText(
              'Under the Kenya Data Protection Act, you have the following rights:',
            ),
            _buildBulletPoint(
              'Right to Access: To request copies of your personal data.',
            ),
            _buildBulletPoint(
              'Right to Rectification: To correct inaccurate or incomplete data.',
            ),
            _buildBulletPoint(
              'Right to Erasure (Right to be Forgotten): To request the deletion of your data.',
            ),
            _buildBulletPoint(
              'Right to Data Portability: To receive your data in a structured, commonly used format.',
            ),
            _buildBulletPoint(
              'Right to Object: To object to the processing of your data.',
            ),
            _buildText(
              'To exercise these rights, please contact us at info@tijafinancials.com.',
            ),

            _buildSectionTitle('9. Third-Party Services (e.g., Cloud Backup)'),
            _buildText(
              'If you opt to sync data via third-party services (e.g., Google Drive/Dropbox), your data is subject to their privacy policies.',
            ),

            _buildSectionTitle('10. Children\'s Data'),
            _buildText(
              'Our app is not intended for use by children under the age of 18. We do not knowingly collect data from children.',
            ),

            _buildSectionTitle('11. Changes to This Policy'),
            _buildText(
              'We may update this policy periodically. We will notify you of any changes by posting the new policy in the app and updating the "Last Updated" date.',
            ),

            _buildSectionTitle('12. Contact Us'),
            _buildText(
              'If you have questions or concerns about this privacy policy, please contact our Data Protection Officer at:',
            ),
            _buildText('Email: info@tijafinancials.com'),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(String text) {
    return Text(
      text,
      style: GoogleFonts.outfit(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF1A1A1A),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, bottom: 8.0),
      child: Text(
        title,
        style: GoogleFonts.outfit(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF2E7D32), // Tija Green
        ),
      ),
    );
  }

  Widget _buildText(String text) {
    return Text(
      text,
      style: GoogleFonts.outfit(
        fontSize: 15,
        height: 1.5,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, top: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Icon(Icons.circle, size: 6, color: Colors.black54),
          ),
          const SizedBox(width: 12),
          Expanded(child: _buildText(text)),
        ],
      ),
    );
  }
}

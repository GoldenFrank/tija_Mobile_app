import 'dart:io';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class MpesaTransaction {
  final String date;
  final String details;
  final double amount;
  final bool isExpense;
  final double balance;
  final String category;

  MpesaTransaction({
    required this.date,
    required this.details,
    required this.amount,
    required this.isExpense,
    required this.balance,
    required this.category,
  });
}

class MpesaParserService {
  /// Parses an M-PESA PDF statement and returns a list of transactions
  Future<List<MpesaTransaction>> parseStatement(String filePath) async {
    try {
      final File file = File(filePath);
      if (!await file.exists()) throw Exception('File not found: $filePath');

      final bytes = await file.readAsBytes();
      final document = PdfDocument(inputBytes: bytes);

      String text = PdfTextExtractor(document).extractText();
      document.dispose();

      return _extractTransactions(text);
    } catch (e) {
      print('Error parsing M-PESA statement: $e');
      return [];
    }
  }

  List<MpesaTransaction> _extractTransactions(String text) {
    List<MpesaTransaction> transactions = [];

    // Regex pattern for common M-PESA statement formats
    final RegExp pattern = RegExp(
      r'([A-Z]{2}\d{2}[A-Z0-9]+)?\s*(\d{1,2}/\d{1,2}/\d{4})\s*(\d{1,2}:\d{2})?\s*(.+?)\s+([-+]?[0-9,]+\.\d{2})\s+([0-9,]+\.\d{2})',
      multiLine: true,
    );

    // Simpler fallback pattern
    final RegExp simplePattern = RegExp(
      r'(\d{1,2}/\d{1,2}/\d{4})\s+(.+?)\s+([-+]?[0-9,]+\.\d{2})\s+([0-9,]+\.\d{2})',
      multiLine: true,
    );

    Iterable<RegExpMatch> matches = pattern.allMatches(text);
    if (matches.isEmpty) matches = simplePattern.allMatches(text);

    for (var match in matches) {
      try {
        String date;
        String details;
        String amountStr;
        String balanceStr;

        if (match.groupCount >= 6) {
          date = match.group(2) ?? '';
          details = match.group(4)?.trim() ?? '';
          amountStr = match.group(5) ?? '0';
          balanceStr = match.group(6) ?? '0';
        } else {
          date = match.group(1) ?? '';
          details = match.group(2)?.trim() ?? '';
          amountStr = match.group(3) ?? '0';
          balanceStr = match.group(4) ?? '0';
        }

        double amount = _parseAmount(amountStr);
        bool isExpense = amountStr.contains('-') || amount < 0;
        amount = amount.abs();

        double balance = _parseAmount(balanceStr);
        String category = _categorizeTransaction(details);
        String formattedDate = _formatDate(date);

        transactions.add(MpesaTransaction(
          date: formattedDate,
          details: details,
          amount: amount,
          isExpense: isExpense,
          balance: balance,
          category: category,
        ));
      } catch (e) {
        print('Skipping malformed transaction: $e');
        continue;
      }
    }

    return transactions;
  }

  double _parseAmount(String amountStr) {
    String cleaned = amountStr.replaceAll(RegExp(r'[KES,\s]'), '').replaceAll('+', '');
    return double.tryParse(cleaned) ?? 0.0;
  }

  String _formatDate(String date) {
    try {
      final parts = date.split('/');
      if (parts.length == 3) {
        return '${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}';
      }
    } catch (_) {}
    return date;
  }

  String _categorizeTransaction(String details) {
    final d = details.toLowerCase();

    // Utilities
    if (d.contains('kplc') || d.contains('nairobi water') || d.contains('safaricom') || d.contains('airtel') || d.contains('telkom')) return 'Utilities';
    // Transport
    if (d.contains('uber') || d.contains('bolt') || d.contains('matatu') || d.contains('taxi') || d.contains('fuel') || d.contains('petrol')) return 'Transport';
    // Shopping/Groceries
    if (d.contains('carrefour') || d.contains('naivas') || d.contains('quickmart') || d.contains('tuskys') || d.contains('shoprite') || d.contains('supermarket')) return 'Shopping';
    // Food & Dining
    if (d.contains('restaurant') || d.contains('cafe') || d.contains('kfc') || d.contains('pizza') || d.contains('java') || d.contains('artcaffe')) return 'Food';
    // Entertainment
    if (d.contains('netflix') || d.contains('spotify') || d.contains('cinema') || d.contains('movie')) return 'Entertainment';
    // Healthcare
    if (d.contains('hospital') || d.contains('clinic') || d.contains('pharmacy') || d.contains('doctor')) return 'Healthcare';

    return 'Other';
  }
}

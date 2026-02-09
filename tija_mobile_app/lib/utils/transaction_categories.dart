class TransactionCategories {
  static const Map<String, List<String>> income = {
    '💼 Employment & Work': [
      'Salary / Wages',
      'Freelance / Contract work',
      'Overtime / Bonus',
    ],
    '🏪 Business & Self-Employment': [
      'Business income',
      'Side hustle',
      'Online sales / Gig income',
    ],
    '📲 Transfers & Cash': [
      'Mobile money received (M-PESA / Wallet)',
      'Bank transfer received',
      'Cash received',
    ],
    '🎁 Other Income': [
      'Gifts received',
      'Refunds / Cashback',
      'Reimbursements',
    ],
  };

  static const Map<String, List<String>> expense = {
    '🏠 Housing & Utilities': [
      'Rent / Mortgage',
      'Electricity',
      'Water',
      'Internet / TV',
    ],
    '🛒 Food & Groceries': [
      'Groceries',
      'Restaurant / Dining',
      'Coffee / Snacks',
    ],
    '🚗 Transport': ['Fuel', 'Public Transport / Taxi', 'Vehicle Maintenance'],
    '💊 Health & Wellness': [
      'Medical / Pharmacy',
      'Gym / Fitness',
      'Insurance',
    ],
    '🎭 Lifestyle & Entertainment': [
      'Subscriptions (Netflix, etc)',
      'Movies / Events',
      'Hobbies',
    ],
    '💰 Financial & Debt': [
      'Loan Repayment',
      'Savings / Investment',
      'Bank Fees',
    ],
    '💡 Other Expenses': ['Gifts', 'Shopping', 'Miscellaneous'],
  };

  static List<String> allIncome() =>
      income.values.expand((element) => element).toList();
  static List<String> allExpense() =>
      expense.values.expand((element) => element).toList();
}

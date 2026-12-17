class BankAccount {
  final String accountNumber;
  String ownerName;
  String email;
  String accountType;
  final DateTime openedAt;
  double balance;
  bool isActive;

  BankAccount({
    required this.accountNumber,
    required this.ownerName,
    required this.email,
    required this.accountType,
    required this.balance,
    DateTime? openedAt,
    this.isActive = true,
  }) : openedAt = openedAt ?? DateTime.now();

  bool deposit(double amount) {
    if (!isActive || amount <= 0) return false;
    balance += amount;
    return true;
  }

  bool withdraw(double amount) {
    if (!isActive || amount <= 0 || amount > balance) return false;
    balance -= amount;
    return true;
  }

  void close() {
    isActive = false;
  }

  @override
  String toString() =>
      'Account $accountNumber | $ownerName | $accountType | Balance: ${formatCurrency(balance)} | ${isActive ? 'Active' : 'Closed'}';
}

BankAccount? findAccountByNumber(
  List<BankAccount> accounts,
  String accountNumber,
) {
  for (final account in accounts) {
    if (account.accountNumber == accountNumber) return account;
  }
  return null;
}

double? parseAmount(String? input) => double.tryParse(input?.trim() ?? '');

String formatCurrency(double amount) => '\$${amount.toStringAsFixed(2)}';

import 'package:bank_app/src/internal.dart';
import 'package:test/test.dart';

void main() {
  BankAccount createAccount({double balance = 100, bool isActive = true}) =>
      BankAccount(
        accountNumber: '10010001',
        ownerName: 'Alex Morgan',
        email: 'alex@example.com',
        accountType: 'Checking',
        balance: balance,
        isActive: isActive,
        openedAt: DateTime(2023, 5, 12),
      );

  group('BankAccount', () {
    test('stores account details and formats summary', () {
      final account = createAccount();

      expect(account.accountNumber, '10010001');
      expect(account.ownerName, 'Alex Morgan');
      expect(account.openedAt, DateTime(2023, 5, 12));
      expect(account.toString(), contains('Balance: \$100.00'));
    });

    test('deposit increases balance for positive amounts', () {
      final account = createAccount();

      expect(account.deposit(25.50), isTrue);
      expect(account.balance, closeTo(125.50, 0.001));
    });

    test('withdrawal reduces balance when funds are sufficient', () {
      final account = createAccount();

      expect(account.withdraw(30), isTrue);
      expect(account.balance, 70);
    });

    test('rejects zero and negative transaction amounts', () {
      final account = createAccount();

      expect(account.deposit(0), isFalse);
      expect(account.deposit(-1), isFalse);
      expect(account.withdraw(0), isFalse);
      expect(account.withdraw(-1), isFalse);
      expect(account.balance, 100);
    });

    test('rejects withdrawals above the available balance', () {
      final account = createAccount();

      expect(account.withdraw(100.01), isFalse);
      expect(account.balance, 100);
    });

    test('closed accounts reject deposits and withdrawals', () {
      final account = createAccount();
      account.close();

      expect(account.deposit(10), isFalse);
      expect(account.withdraw(10), isFalse);
      expect(account.isActive, isFalse);
      expect(account.balance, 100);
    });
  });

  group('Account utilities', () {
    test('finds an account by number and returns null when missing', () {
      final accounts = [createAccount()];

      expect(findAccountByNumber(accounts, '10010001'), same(accounts.first));
      expect(findAccountByNumber(accounts, 'missing'), isNull);
    });

    test('parses valid amounts and rejects invalid input', () {
      expect(parseAmount(' 12.50 '), 12.5);
      expect(parseAmount('not an amount'), isNull);
      expect(parseAmount(null), isNull);
    });

    test('formats currency with two decimal places', () {
      expect(formatCurrency(12), '\$12.00');
      expect(formatCurrency(12.5), '\$12.50');
    });
  });
}

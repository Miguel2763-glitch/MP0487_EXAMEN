class AppConstants {
  static const String welcomeMessage = '=== Welcome to Northstar Bank ===';
  static const String mainMenuTitle = '--- ACCOUNT MANAGEMENT ---';
  static const String menuOption1 = '1. List accounts';
  static const String menuOption2 = '2. Open an account';
  static const String menuOption3 = '3. Show account data';
  static const String menuOption4 = '4. Show balance';
  static const String menuOption5 = '5. Deposit';
  static const String menuOption6 = '6. Withdraw';
  static const String menuOption7 = '7. Close an account';
  static const String menuOption8 = '8. Exit';
  static const String menuPrompt = 'Select an option (1-8): ';
  static const String invalidMenuChoiceError =
      'Invalid option. Choose a number from 1 to 8.';
  static const String sessionExitMessage = 'Thank you for banking with us.';
  static const String noAccountsMessage = 'No accounts found.';
  static const String accountNumberPrompt = 'Account number: ';
  static const String ownerNamePrompt = 'Account holder name: ';
  static const String emailPrompt = 'Email address: ';
  static const String accountTypePrompt = 'Account type (Checking/Savings): ';
  static const String amountPrompt = 'Amount: ';
  static const String accountNotFoundMessage = 'Account not found.';
  static const String accountClosedMessage = 'This account is closed.';
  static const String invalidAmountMessage = 'Enter an amount greater than zero.';
  static const String insufficientFundsMessage = 'Insufficient funds.';
  static const String accountCreatedMessage = 'Account opened successfully.';
  static const String depositSuccessMessage = 'Deposit completed.';
  static const String withdrawalSuccessMessage = 'Withdrawal completed.';
  static const String accountClosedSuccessMessage = 'Account closed.';
  static const String accountAlreadyExistsMessage =
      'An account with that number already exists.';
}

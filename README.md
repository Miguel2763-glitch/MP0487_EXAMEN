# Northstar Bank - Bank Account Management System

A command-line bank account management application written in Dart. The application demonstrates interactive CLI development, account management, financial transactions, input validation, and test-driven development practices.

## Project Focus

Northstar Bank provides a complete in-memory banking demonstration with:

- Account Management: Create accounts and find, list, or inspect them
- Account Data: Store the holder name, email, account type, opening date, and status
- Balance Operations: Check balances and process deposits or withdrawals
- Transaction Validation: Reject invalid amounts, insufficient funds, and closed accounts
- Account Closure: Close only accounts with a zero balance
- Command-line Interface: Interactive menu-based navigation for bank operations

## Features

### Account Management

- List all accounts stored in the current session
- Open a new Checking or Savings account
- Generate sequential account numbers automatically
- Find accounts by account number
- View holder and account details
- Show the current balance

### Banking Operations

- Deposit positive amounts into active accounts
- Withdraw funds while ensuring sufficient balance
- Prevent invalid or negative transaction amounts
- Block transactions for closed accounts
- Close accounts only when the remaining balance is zero

### Data and Validation

- Validate required account holder information
- Parse and validate monetary input
- Format balances with two decimal places
- Search for missing or unknown accounts safely
- Keep all account data in memory for the duration of the session

## How to Run the Project Locally

### 1. Get Dependencies

From the repository root, enter the Dart package directory:

```bash
cd bank
dart pub get
```

### 2. Run the Application

Execute the main application:

```bash
dart run bin/main.dart
```

You can also run it from the `bank/bin` directory:

```bash
dart main.dart
```

## Interactive Menu Options

The application provides the following menu options:

1. List accounts
2. Open an account
3. Show account data
4. Show account balance
5. Deposit funds
6. Withdraw funds
7. Close an account
8. Exit

The application starts with two sample accounts:

- Alex Morgan - Account `10010001` - Checking - $1250.00
- Sam Rivera - Account `10010002` - Savings - $4800.50

## Example Usage

```text
=== Welcome to Northstar Bank ===

--- ACCOUNT MANAGEMENT ---
1. List accounts
2. Open an account
3. Show account data
4. Show balance
5. Deposit
6. Withdraw
7. Close an account
8. Exit
Select an option (1-8): 1

--- Accounts ---
Account 10010001 | Alex Morgan | Checking | Balance: $1250.00 | Active
Account 10010002 | Sam Rivera | Savings | Balance: $4800.50 | Active
```

After selecting a deposit or withdrawal, enter an account number and amount when prompted.

## Data Structures

### `BankAccount`

Represents a bank account with:

- Account number
- Account holder name and email
- Account type
- Opening date
- Current balance
- Active or closed status

### Core Utility Functions

- `findAccountByNumber()` - Locate an account by account number
- `parseAmount()` - Convert text input into a numeric amount
- `formatCurrency()` - Format balances as currency with two decimal places

## Testing

Run the complete test suite from the `bank` package directory:

```bash
dart test
```

Run tests with verbose output:

```bash
dart test -v
```

The tests are located in `test/bank_app_test.dart` and cover:

- Account creation and summary formatting
- Account lookup
- Positive and invalid deposits
- Successful and insufficient withdrawals
- Closed-account restrictions
- Amount parsing
- Currency formatting

All tests are currently passing: 9 tests passed.

## Project Structure

```text
MP0487_RA1RA2RA3RA4_ProjectDart_Bank/
├── README.md
└── bank/
    ├── bin/
    │   └── main.dart                 # CLI entry point and menu handling
    ├── lib/
    │   └── src/
    │       ├── constants.dart        # Menu text and application messages
    │       └── internal.dart         # BankAccount model and utility functions
    ├── test/
    │   └── bank_app_test.dart        # Unit tests
    ├── pubspec.yaml                  # Package configuration
    └── analysis_options.yaml         # Linter rules
```

## Dependencies

- `lints: ^6.0.0` - Dart linting rules for code quality
- `test: ^1.25.6` - Testing framework for Dart

No runtime third-party packages are currently required.

## Core Functions

### Account Operations

- `listAccounts()` - Display all accounts
- `openAccount()` - Create a new account
- `showAccountData()` - Display account details
- `showBalance()` - Display an account balance
- `closeAccount()` - Close a zero-balance account

### Transaction Operations

- `processTransaction()` - Process deposits or withdrawals
- `deposit()` - Increase an active account's balance
- `withdraw()` - Reduce a balance when funds are sufficient
- `promptForAccount()` - Search for an account using user input

## Future Enhancements

- Persistent storage using a database or file system
- Separate transaction history records
- Account statement and history reports
- Improved handling for decimal currency values
- Support for account number uniqueness checks
- Authentication and account holder security
- Multiple-currency support
- Web or mobile interface using Flutter
- Monthly interest calculation for savings accounts
- Configurable overdraft limits


class BankAccount {
  final int accountId;
  final String accountOwner;
  double _balance;

  BankAccount(this.accountId, this.accountOwner, this._balance);

  double get balance => _balance;

  void withdraw(double amount) {
    if (amount > _balance) {
      throw Exception('Insufficient balance for withdrawal!');
    } else if (amount <= 0) {
      throw Exception('Withdrawal must be gretaer than 0');
    } else {
      _balance -= amount;
    }
  }

  void credit(double amount) {
    _balance += amount;
  }
}

class Bank {
  Map<int, BankAccount> _accounts = {};
  String name;

  Bank({required this.name});

  BankAccount createAccount(int accountId, String accountOwner) {
    if (_accounts.containsKey(accountId)) {
      throw Exception('Account with ID $accountId already exists!');
    }
    var account = BankAccount(accountId, accountOwner, 0);
    _accounts[accountId] = account;
    return account;
  }

  BankAccount? getAccount(int accountId) {
    return _accounts[accountId];
  }
}

void main() {
  Bank myBank = Bank(name: "CADT Bank");
  BankAccount ronanAccount = myBank.createAccount(100, 'Ronan');

  print(ronanAccount.balance); // Balance: $0
  ronanAccount.credit(100);
  print(ronanAccount.balance); // Balance: $100
  ronanAccount.withdraw(50);
  print(ronanAccount.balance); // Balance: $50

  try {
    ronanAccount.withdraw(75); // This will throw an exception
  } catch (e) {
    print(e); // Output: Exception: Insufficient balance for withdrawal!
  }

  try {
    myBank.createAccount(100, 'Honlgy'); // This will throw an exception
  } catch (e) {
    print(e); // Output: Exception: Account with ID 100 already exists!
  }
}

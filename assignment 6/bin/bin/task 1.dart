//Implement Class BankAccount

class BankAccount {
  String accountID;
  double balance;

  // First constructor
  BankAccount(this.accountID, this.balance);

  // Second constructor
  BankAccount.empty(this.accountID) : balance = 0;

  // Withdraw money if balance is sufficient
  void withdraw(double amount) {
    if (amount <= balance) {
      balance -= amount;
    }
  }

  // Deposit money
  void deposit(double amount) {
    balance += amount;
  }
}

void main() {
  // First constructor
  BankAccount account1 = BankAccount("12345", 5000);

  // Second constructor
  BankAccount account2 = BankAccount.empty("67890");

  account1.deposit(1000);
  account1.withdraw(2000);

  account2.deposit(3000);
  account2.withdraw(1000);
}
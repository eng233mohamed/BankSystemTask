import 'client.dart';

class BankAccount {
  final int accID;
  final client owner;
  double _balance;

  BankAccount(this.accID, this.owner, this._balance);

  BankAccount.empty(this.accID, this.owner) : _balance = 0;

  double get balance => _balance;

  bool deposit(double amount) {
    if (amount <= 0) return false;
    _balance += amount;
    return true;
  }

  bool withdraw(double amount) {
    if (amount <= 0 || amount > _balance) return false;
    _balance -= amount;
    return true;
  }
}

// import 'Bankaccount.dart';
// import 'client.dart';

// class SavingBankAccounts extends BankAccount {
//   double minBalance = 1000;
//   SavingBankAccounts(double _balance, int accID, client owner)
//     : super(accID, owner, _balance) {
//     _balance = minBalance;
//   }

//   @override
//   bool deposit(double amount) {
//     if (amount >= 100) {
//       return super.deposit(amount);
//     } else {
//       print(
//         'Minimum deposit amount is 100. Your deposit of $amount is not accepted.',
//       );
//       return false;
//     }
//   }

//   @override
//   bool withdraw(double amount) {
//     if (super.withdraw(amount) && super.balance < minBalance) {
//       print('You cannot withdraw more than your available balance.');
//       return false;
//     } else {
//       return true;
//     }
//   }
// }

import 'Bankaccount.dart';
import 'client.dart';

class SavingsBankAccount extends BankAccount {
  double minBalance;

  SavingsBankAccount(
    int accID,
    client owner,
    double initialBalance, {
    this.minBalance = 1000,
  }) : super(accID, owner, initialBalance) {
    if (initialBalance < minBalance) {
      throw ArgumentError('Initial balance must be at least $minBalance');
    }
  }

  @override
  bool deposit(double amount) {
    if (amount < 100) return false;
    return super.deposit(amount);
  }

  @override
  bool withdraw(double amount) {
    if (balance - amount < minBalance) return false;
    return super.withdraw(amount);
  }
}

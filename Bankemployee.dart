import 'Bank.dart';
import 'Bankaccount.dart';

class employee extends Bank {
  String name;
  int id;
  String position;

  employee(this.name, this.id, this.position);

  void createAccount(BankAccount account, Bank bank) {
    bank.addAccount(account);
    print('Account created successfully for ${account.owner.Name}');
  }

  @override
  void listAccounts() {
    print('Listing all accounts:');
    super.listAccounts();
  }

  void displayAccountDetails(int accID) {
    print('Searching for account with ID: $accID');
    findAccountById(accID);
  }

  void withdrawFromAccount(int accID, double amount) {
    for (var account in accounts) {
      if (account.accID == accID) {
        if (account.withdraw(amount)) {
          print(
            'Withdrawal of $amount successful. New balance: ${account.balance}',
          );
        } else {
          print('Withdrawal failed. Check the amount and balance.');
        }
        return;
      }
    }
    print('Account with ID $accID not found.');
  }

  void depositToAccount(int accID, double amount) {
    for (var account in accounts) {
      if (account.accID == accID) {
        if (account.deposit(amount)) {
          print(
            'Deposit of $amount successful. New balance: ${account.balance}',
          );
        } else {
          print('Deposit failed. Check the amount.');
        }
        return;
      }
    }
    print('Account with ID $accID not found.');
  }
}

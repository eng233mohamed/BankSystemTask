import 'Bankaccount.dart';

class Bank {
  List<BankAccount> accounts = [];
  void addAccount(BankAccount account) {
    accounts.add(account);
  }

  void listAccounts() {
    for (var account in accounts) {
      print(
        'Account ID: ${account.accID}, Owner: ${account.owner.Name}, Balance: ${account.balance}',
      );
    }
  }

  void findAccountById(int accID) {
    for (var account in accounts) {
      if (account.accID == accID) {
        print(
          'Account ID: ${account.accID}, Owner: ${account.owner.Name}, Balance: ${account.balance}',
        );
        return;
      }
    }
    print('Account with ID $accID not found.');
  }
}

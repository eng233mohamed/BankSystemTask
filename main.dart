import 'Bank.dart';
import 'Bankaccount.dart';
import 'SavingBankaccounts.dart';
import 'client.dart';

main() {
  Bank bank = Bank();
  BankAccount account1 = BankAccount(
    1,
    client('123 Main St', 30, Name: 'Alice'),
    5000,
  );
  BankAccount account2 = BankAccount(
    2,
    client('456 Elm St', 25, Name: 'Bob'),
    3000,
  );

  bank.addAccount(account1);
  bank.addAccount(account2);

  SavingsBankAccount savingAccount = SavingsBankAccount(
    3,
    client('789 Oak St', 40, Name: 'Charlie'),
    1500,
  );

  bank.addAccount(savingAccount);

  print('Initial account details:');
  bank.listAccounts();

  print('\nDepositing 200 to account 1:');
  account1.deposit(200);
  bank.findAccountById(1);

  print('\nWithdrawing 1000 from account 2:');
  account2.withdraw(1000);
  bank.findAccountById(2);

  print(
    '\nAttempting to withdraw 600 from saving account (should fail due to min balance):',
  );
  savingAccount.withdraw(600);
  bank.findAccountById(3);

  print('\nDepositing 50 to saving account (should fail due to min deposit):');
  savingAccount.deposit(50);
  bank.findAccountById(3);

  print('\nDepositing 200 to saving account:');
  savingAccount.deposit(200);
  bank.findAccountById(3);
}

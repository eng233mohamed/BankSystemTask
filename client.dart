import 'Bankaccount.dart';

class client {
  String Name;
  String Address;
  int age;
  BankAccount? account;

  client(this.Address, this.age, {required this.Name});
}

import 'armortitan.dart';
import 'attacktitan.dart';
import 'beasttitan.dart';
import 'human.dart';

void main() {
  var armor = ArmorTitan()..powerPoint = 3;
  var attack = AttackTitan()..powerPoint = 10;
  var beast = BeastTitan()..powerPoint = 8;
  var human = Human()..powerPoint = 2;

  print(armor.powerPoint);
  print(armor.terjang());

  print(attack.powerPoint);
  print(attack.punch());

  print(beast.powerPoint);
  print(beast.lempar());

  print(human.powerPoint);
  print(human.killAllTitan());
}

import 'dart:math';

class DigitalInt {
  final List<int> digits;
  DigitalInt.fromDigits(this.digits);
  DigitalInt.fromValue([int value = 0]): digits = [value] {normalize();}
  int get value => [for (int i = 0; i < digits.length; i += 1)
    pow(10, i).toInt() * digits[i]
  ].fold(0, (a, b) => a + b);

  void normalize() {
    if (digits.isEmpty) digits.add(0);
    for (int i = 0; i < digits.length; i += 1) {
      if (digits[i] > 9) {
        if (i == digits.length - 1) {
          digits.add(0);
        }
        digits[i + 1] += digits[i] ~/ 10;
        digits[i] %= 10;
      }
    }
    int endIndex = digits.lastIndexWhere((digit) => digit != 0);
    digits.sublist(0, endIndex == -1 ? null : endIndex + 1);
  }

  @override bool operator ==(Object other) => other is DigitalInt && other.value == value;
  @override int get hashCode => value;
  @override String toString() => value.toString();
}

sealed class Button {
  DigitalInt apply(DigitalInt display);
}

class AppendButton implements Button {
  final int value;
  AppendButton(this.value);
  @override
  String toString() => '[$value]';

  @override DigitalInt apply(DigitalInt display) => DigitalInt.fromDigits(
    display.digits.toList()..insert(0, value)
  );
}

class MultiplyButton implements Button {
  final int value;
  MultiplyButton(this.value);
  String toString() => '[*$value]';

  @override DigitalInt apply(DigitalInt display) => DigitalInt.fromDigits(
    display.digits.map((digit) => digit * value).toList()
  );
}

class DivideButton implements Button {
  final int value;
  DivideButton(this.value);
  String toString() => '[/$value]';

  @override DigitalInt apply(DigitalInt display) => DigitalInt.fromValue(display.value ~/ value);
}

class ReplaceButton implements Button {
  final int target;
  final int substitute;
  ReplaceButton(this.target, this.substitute);
  String toString() => '[$target->$substitute]';

  @override DigitalInt apply(DigitalInt display) => DigitalInt.fromDigits([
    for (int digit in (display..normalize()).digits) (digit == target
      ? substitute
      : digit
    )
  ]);
}

class OctalButton implements Button {
  OctalButton();
  String toString() => '[oct]';

  @override DigitalInt apply(DigitalInt display) => DigitalInt.fromDigits(
    display.value.toRadixString(8).split('').reversed.map(int.parse).toList()
  );
}

class BackspaceButton implements Button {
  BackspaceButton();
  String toString() => '[bksp]';

  @override DigitalInt apply(DigitalInt display) => DigitalInt.fromDigits(
    (display..normalize()).digits.sublist(1)
  );
}

Button readButton(String button) {  
  if (button == '[oct]') {
    return OctalButton();
  }
  else if (button == '[bksp]') {
    return BackspaceButton();
  }
  else {
    RegExpMatch? match = RegExp(r'\[([*/]?)(\d+)\]').allMatches(button).singleOrNull;
    if (match?.group(1) == '*') {
      return MultiplyButton(int.parse(match!.group(2)!));
    }
    else if (match?.group(1) == '/') {
      return DivideButton(int.parse(match!.group(2)!));
    }
    else if (match?.group(1) == '') {
      return AppendButton(int.parse(match!.group(2)!));
    }
    else {
      match = RegExp(r'\[(\d+)->(\d+)\]').allMatches(button).singleOrNull;
      if (match == null) throw StateError(button);
      else return ReplaceButton(int.parse(match.group(1)!), int.parse(match.group(2)!));
    }
  }
}
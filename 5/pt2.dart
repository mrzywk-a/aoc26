import '../utils.dart';
import 'microwave.dart';
import 'pt1.dart';

int part2(List<Button> buttons) {
  Set<int> searched = {};
  int search(DigitalInt start) {
    int total = 0;
    for (Button button in buttons) {
      DigitalInt next = button.apply(start)..normalize();
      int value = next.value;
      if (next.digits.length <= 4 && !searched.contains(value)) {
        searched.add(value);
        total += search(next) + value;
      }
    }
    return total;
  }
  return search(DigitalInt.fromValue(0));
}

void main(List<String> args) {
  run(args.single, part2, readButtons);
}
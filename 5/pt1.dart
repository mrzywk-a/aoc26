import '../utils.dart';
import 'microwave.dart';

int part1(List<Button> buttons) {
  Set<int> outputs = {};
  for (int i = 0; i < buttons.length; i += 1) {
    for (int j = 0; j < buttons.length; j += 1) {
      for (int k = 0; k < buttons.length; k += 1) {
        outputs.add(
          buttons[k].apply(buttons[j].apply(buttons[i].apply(
            DigitalInt.fromValue(0)
          ))).value
        );
      }
    }
  }
  return outputs.fold(0, (a, b) => a + b);
}

List<Button> readButtons(List<String> input) =>
  input.single.split(' ').map(readButton).toList()
;

void main(List<String> args) {
  run(args.single, part1, readButtons);
}
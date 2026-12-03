import '../utils.dart';

enum Color {
  Red, Orange, Yellow, Green, Blue, Violet
}

int part1(List<Color> program) {
  int distance = 0;
  Color current = Color.Red;
  for (Color next in program) {
    int jump = (next.index - current.index) % 6;
    if (jump == 0) jump = 6;
    distance += jump;
    current = next;
  }
  return distance;
}

List<Color> readProgram(List<String> input) =>
  input.single.split('').map(
    (e) => switch (e) {
      'r' => Color.Red,
      'o' => Color.Orange,
      'y' => Color.Yellow,
      'g' => Color.Green,
      'b' => Color.Blue,
      'v' => Color.Violet,
      _ => throw e
    }
  ).toList()
;

void main(List<String> args) {
  run(args.single, part1, readProgram);
}
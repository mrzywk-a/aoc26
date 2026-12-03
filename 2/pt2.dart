import '../utils.dart';
import 'pt1.dart';

int part2(List<Color> program) {
  Map<Color, int> counts = {};
  for (Color step in program) {
    counts[step] = counts.putIfAbsent(step, () => 0) + 1;
  }
  List<Color> newProgram = [];
  for (Color color in [Color.Red, ...Color.values.reversed.take(5)]) {
    newProgram.addAll(List.filled(counts[color] ?? 0, color));
  }
  return part1(newProgram);
}

void main(List<String> args) {
  run(args.single, part2, readProgram);
}
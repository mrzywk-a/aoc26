import '../utils.dart';
import 'pt1.dart';

int part2(List<int> ids) => 
  (getCounts(ids).entries.toList()..sort((a, b) => a.value - b.value))
  .take(3)
  .map((entry) => entry.key)
  .reduce((a, b) => a * b)
;

void main(List<String> filename) {
  run(
    filename.single,
    part2,
    (input) => input.map((e) => int.parse(e)).toList()
  );
}
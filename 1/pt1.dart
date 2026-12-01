import '../utils.dart';

Map<int, int> getCounts(List<int> ids) {
  Map<int, int> counts = {};
  for (int id in ids) {
    counts[id] = counts.putIfAbsent(id, () => 0) + 1;
  }
  return counts;
}

int part1(List<int> ids) => 
  (getCounts(ids).entries.toList()..sort((a, b) => b.value - a.value))
  .take(3)
  .map((entry) => entry.key)
  .reduce((a, b) => a * b)
;

void main(List<String> filename) {
  run(
    filename.single,
    part1,
    (input) => input.map((e) => int.parse(e)).toList()
  );
}
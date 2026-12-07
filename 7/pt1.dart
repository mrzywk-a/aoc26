import '../utils.dart';

Vector Function(String) getFinder(Map<String, (Vector?, List<String>)> instructions) {
  Vector finder(String label) => switch (instructions[label]) {
    (Vector position, []) => position,
    (Vector difference, [String source]) => finder(source) + difference,
    (null, [String a, String b]) => midpointOf(finder(a), finder(b)),
    _ => throw StateError('$label: ${instructions[label]}')
  };
  return finder;
}

Map<String, List<(Vector?, List<String>)>> readInstructions(List<String> input) {
  final RegExp atRegexp = RegExp(r'at (\d+),(\d+)');
  final RegExp fromRegexp = RegExp(r'([+-]\d+),([+-]\d+) from ([A-Z]+)');
  final RegExp betweenRegexp = RegExp(r'between ([A-Z]+) and ([A-Z]+)');
  Map<String, List<(Vector?, List<String>)>> output = {};
  for (String line in input) {
    List<String> parts = line.split(' is ');
    if (parts[1].startsWith('at')) {
      RegExpMatch match = atRegexp.allMatches(parts[1]).single;
      output.putIfAbsent(parts[0], () => []).add(
        (Vector(int.parse(match.group(1)!), int.parse(match.group(2)!)), [])
      );
    }
    else if (parts[1].startsWith('between')) {
      RegExpMatch match = betweenRegexp.allMatches(parts[1]).single;
      output.putIfAbsent(parts[0], () => []).add(
        (null, [match.group(1)!, match.group(2)!])
      );
    }
    else {
      RegExpMatch match = fromRegexp.allMatches(parts[1]).single;
      output.putIfAbsent(parts[0], () => []).add(
        (Vector(int.parse(match.group(1)!), int.parse(match.group(2)!)), [match.group(3)!])  
      );
    }
  }
  return output;
}

void main(List<String> args) {
  run(
    args.single,
    (instructions) => getFinder(instructions.map(((key, value) => MapEntry(key, value.first))))('SHOVEL'),
    readInstructions
  );
}
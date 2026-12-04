import '../utils.dart';

enum Color {
  Red, Orange, Yellow, Green, Blue, Violet
}

List<List<Color?>> readBarcodes(List<String> barcodes) =>
  barcodes.map((barcode) =>
    barcode.split('').map((symbol) => switch (symbol) {
      'r' => Color.Red,
      'o' => Color.Orange,
      'y' => Color.Yellow,
      'g' => Color.Green,
      'b' => Color.Blue,
      'v' => Color.Violet,
      '?' => null,
      _ => throw symbol
    }).toList()
  ).toList()
;

int findMinimalInstructions(List<Color?> barcode) {
  // get indexes of each color
  final Map<Color, List<int>> indices = {};
  for (final (int, Color?) symbol in barcode.indexed) {
    if (symbol.$2 != null) {
      indices.putIfAbsent(symbol.$2!, () => []).add(symbol.$1);
    }
  };
  // find lowest number where modulo results in no overlap
  modLoop: for (int mod = 1; ; mod += 1) {
    Map<Color, Set<int>> moduloIndices = {for (MapEntry<Color, List<int>> entry in indices.entries)
      entry.key: entry.value.map((index) => index % mod).toSet()
    };
    for (int i = 0; i < Color.values.length - 1; i += 1) {
      for (int j = i + 1; j < Color.values.length; j += 1) {
        if (
          moduloIndices[Color.values[i]]?.intersection(
          moduloIndices[Color.values[j]]?? {}
          ).isNotEmpty ?? false
        ) {
          continue modLoop;
        }
      }
    }
    return mod;
  }
}

int part1(List<List<Color?>> barcodes) =>
  barcodes.map((barcode) =>
    findMinimalInstructions(barcode)
  ).fold(0, (a, b) => a + b)
;

void main(List<String> args) {
  run(args.single, part1, readBarcodes);
}
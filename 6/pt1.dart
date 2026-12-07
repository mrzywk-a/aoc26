import '../utils.dart';

List<List<int>> unfoldGrid(List<(int, List<int>)> manual) {
  // record all connections of all lights
  Map<int, List<int>> connections = {};
  for (final line in manual) {
    connections.putIfAbsent(line.$1, () => []).addAll(line.$2);
    for (int light in line.$2) {
      connections.putIfAbsent(light, () => []).add(line.$1);
    }
  }
  // solve the grid
  List<List<int>> grid = [[]];
  Map<int, (int, int)> placed = {};
  int seed = connections.entries.firstWhere((entry) => entry.value.length == 2).key;
  grid[0].add(seed);
  placed[seed] = (0, 0);
  while (placed.length < connections.length) {
    bool eol = 
      grid.last.length != 1 && 
      connections[grid.last.last]!.length == connections[grid.last.first]!.length
    ;
    int next = eol
      ? connections[grid.last.first]!.firstWhere((light) => !placed.containsKey(light))
      : connections[grid.last.last]!.firstWhere((light) => !placed.containsKey(light) && (
        // top row
        (grid.length == 1 && connections[light]!.length < 4) ||
        // below the light up and over by 1
        connections[light]!.any((other) => placed[other] == (grid.length - 2, grid.last.length))
      ))
    ;
    if (eol) grid.add([]);
    placed[next] = (grid.length - 1, grid.last.length);
    grid.last.add(next);
  }
  return grid;
}

int part1(List<(int, List<int>)> manual) {
  List<List<int>> grid = unfoldGrid(manual);
  return grid[grid.length ~/ 2][grid.first.length ~/ 2];
}

List<(int, List<int>)> readManual(List<String> input) => input.map((line) {
  List<String> split = line.split('-');
  return (int.parse(split[0]), split[1].split(',').map(int.parse).toList());
}).toList();

void main(List<String> args) {
  run(args.single, part1, readManual);
}
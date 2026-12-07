import 'dart:collection';
import '../utils.dart';
import 'pt1.dart';

typedef Operation = Vector Function(Vector);
const Vector target1 = const Vector(47, 30);
const Vector target2 = const Vector(29, 59);
const Vector target3 = const Vector(56, 35);
final Vector target1To2 = target2 - target1;
final Vector target2To3 = target3 - target2;
final Vector target3To1 = target1 - target3;

Vector applySequence(Vector start, List<Operation> sequence) {
  Vector next = start;
  for (Operation operation in sequence) next = operation(next);
  return next;
}

Vector part2(List<(int, List<int>)> manual) {
  List<List<int>> grid = unfoldGrid(manual);
  late final Vector coords1;
  late final Vector coords2;
  late final Vector coords3;
  late final Vector coords2026;
  for (int row = 0; row < grid.length; row += 1) {
    for (int col = 0; col < grid[row].length; col += 1) {
      if (grid[row][col] == 1) coords1 = Vector(row, col);
      else if (grid[row][col] == 2) coords2 = Vector(row, col);
      else if (grid[row][col] == 3) coords3 = Vector(row, col);
      else if (grid[row][col] == 2026) coords2026 = Vector(row, col);
    }
  }
  List<Operation> operations = [
    (Vector coords) => Vector(coords.col, (grid.length - 1) - coords.row), // rotate clockwise
    (Vector coords) => Vector((grid.length - 1) - coords.col, coords.row), // rotate counterclockwise
    (Vector coords) => Vector(coords.row, (grid.length - 1) - coords.col), // flip horizontally
    (Vector coords) => Vector((grid.length - 1) - coords.row, coords.col), // flip vertically
  ];
  bool checkSequence(List<Operation> sequence) {
    Vector newCoords1 = applySequence(coords1, sequence);
    Vector newCoords2 = applySequence(coords2, sequence);
    Vector newCoords3 = applySequence(coords3, sequence);
    return (
      target1To2 == newCoords2 - newCoords1 &&
      target2To3 == newCoords3 - newCoords2 &&
      target3To1 == newCoords1 - newCoords3
    );
  }
  Queue<List<Operation>> sequencesToCheck = Queue.of([[]]);
  List<Operation> sequence;
  do {
    sequence = sequencesToCheck.removeFirst();
    for (Operation operation in operations) {
      sequencesToCheck.add(sequence.toList()..add(operation));
    }
  } while (!checkSequence(sequence));
  Vector translation = target1 - applySequence(coords1, sequence);
  return applySequence(coords2026, sequence) + translation;
}

void main(List<String> args) {
  run(args.single, part2, readManual);
}
import '../utils.dart';

const zeroVector = Vector(0, 0);
const diagonalStep = Vector(1, 1);

int part1WithPreprocess(List<List<bool>> forest) {
  // preprocess
  final List<List<Vector>> gridDiagonals = [];
  for (final Vector start in [
    for (int col = -(forest.length - 1); col < forest.first.length; col += 1)
      Vector(0, col) + (col < 0
        ? diagonalStep * -col
        : zeroVector
      )
    ,
  ]) {
    gridDiagonals.add([]);
    for (Vector cell = start; cell.row < forest.length && cell.col < forest.first.length; cell += diagonalStep) {
      if (forest[cell.row][cell.col]) {
        gridDiagonals.last.add(cell);
      }
    }
  }
  // check for squares
  int squaresCount = 0;
  for (final List<Vector> gridDiagonal in gridDiagonals) {
    for (int i = 0; i < gridDiagonal.length - 1; i += 1) {
      for (int j = i + 1; j < gridDiagonal.length; j += 1) {
        final Vector squareDiagonal = gridDiagonal[j] - gridDiagonal[i];
        final Vector cornerA = Vector(
          gridDiagonal[i].row,
          gridDiagonal[i].col + squareDiagonal.col
        );
        final Vector cornerB = Vector(
          gridDiagonal[i].row + squareDiagonal.row,
          gridDiagonal[i].col
        );
        if (forest[cornerA.row][cornerA.col] && forest[cornerB.row][cornerB.col]) {
          squaresCount += 1;
        }
      }
    }
  }
  return squaresCount;
}

List<List<bool>> getForest(List<String> input) =>
  input.map((line) => 
    line.split('').map((cell) => 
      cell == '#'
    ).toList()
  ).toList()
;

void main(List<String> args) {
  run(args.single, part1WithPreprocess, getForest);
}
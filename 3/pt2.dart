import '../utils.dart';
import 'pt1.dart';

int part2NaiveWithPreprocess(List<List<bool>> forest) {
  List<Vector> trees = [];
  for (int row = 0; row < forest.length; row += 1) {
    for (int col = 0; col < forest[row].length; col += 1) {
      if (forest[row][col]) {
        trees.add(Vector(row, col));
      }
    }
  }
  int squaresCount = 0;
  for (int i = 0; i < trees.length - 1; i += 1) {
    for (int j = i + 1; j < trees.length; j += 1) {
      Vector difference = trees[j] - trees[i];
      if (
        // corners cannot be grid-aligned
        difference.row % 2 != difference.col % 2 ||
        // diagonal is considered from the wrong angle (prevent double-count)
        (difference.col < 0 || difference.row <= 0)
      ) continue;
      Vector cornerA = Vector(
        trees[i].row + (difference.row - difference.col) ~/ 2,
        trees[i].col + (difference.row + difference.col) ~/ 2,
      );
      Vector cornerB = Vector(
        trees[i].row + (difference.col + difference.row) ~/ 2,
        trees[i].col + (difference.col - difference.row) ~/ 2,
      );
      if (
        !(
          cornerA.row < 0 || cornerA.row >= forest.length ||
          cornerA.col < 0 || cornerA.col >= forest.first.length ||
          cornerB.row < 0 || cornerB.row >= forest.length ||
          cornerB.col < 0 || cornerB.col >= forest.first.length
        ) &&
        forest[cornerA.row][cornerA.col] &&
        forest[cornerB.row][cornerB.col]
      ) {
        squaresCount += 1;
      }
    }
  }
  return squaresCount;
}

void main(List<String> args) {
  run(args.single, part2NaiveWithPreprocess, getForest);
}
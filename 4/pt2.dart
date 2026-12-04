import '../utils.dart';
import 'pt1.dart';

void main(List<String> args) {
  run(args.single, part1, (input) => readBarcodes([input.join()]));
}
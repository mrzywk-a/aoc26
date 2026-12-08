import '../utils.dart';
import 'pt1.dart';

void main(List<String> args) {
  run(args.single, (PasswordParameters parameters) => generatePassword((
    seed: parameters.seed,
    start: parameters.start + 100000000000000,
    length: parameters.length,
  )), readParameters);
}
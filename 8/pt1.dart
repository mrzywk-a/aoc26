import 'dart:math';
import '../utils.dart';

typedef PasswordParameters = ({String seed, int start, int length});

int getPriorIndex(int offset) {
  int triangleSide = sqrt(offset * 2).floor();
  if ((triangleSide * (triangleSide + 1)) ~/ 2 > offset) triangleSide -= 1;
  int trianglePlus = ((triangleSide + 1) * (triangleSide + 2)) ~/ 2;
  return triangleSide + (trianglePlus - (1 + offset));
}

String getCharacter(String seed, int index) => (index < seed.length)
  ? seed[index]
  : getCharacter(seed, getPriorIndex(index - seed.length))
;

String generatePassword(PasswordParameters parameters) => [
  for (int i = parameters.start - 1; i < parameters.start - 1 + parameters.length; i += 1)
    getCharacter(parameters.seed, i)
  ,
].join();

PasswordParameters readParameters(List<String> input) => (
  seed: input[0].substring('Seed: '.length),
  start: int.parse(input[1].substring('Password start: '.length)),
  length: int.parse(input[2].substring('Password length: '.length)),
);

void main(List<String> args) {
  run(args.single, generatePassword, readParameters);
}
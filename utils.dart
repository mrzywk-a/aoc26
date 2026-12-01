import 'dart:io';

void run<T>(
  String filename,
  int Function(T) solution,
  T Function(List<String>) format
) {
  T input = format(File(filename).readAsLinesSync());
  Stopwatch stopwatch = Stopwatch()..start();
  int result = solution(input);
  stopwatch.stop();
  print(result);
  print('ran in ${stopwatch.elapsedMicroseconds} microseconds');
}
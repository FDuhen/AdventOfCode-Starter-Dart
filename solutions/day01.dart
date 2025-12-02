import 'dart:io';

import '../utils/index.dart';
import '../utils/pair.dart';

class Day01 extends GenericDay {
  Day01() : super(1);

  @override
  String parseInput() {
    final file = File('input/aoc01.txt');
    try {
      final content = file.readAsStringSync();
      return content;
    } catch (e) {
      return '';
    }
  }

  @override
  int solvePart1() {
    final content = parseInput();
    final lines = content.split('\n');

    var pointer = 50;
    var zeroCount = 0;

    for (var i = 0; i < lines.length - 1; i++) {
      pointer += toVal(lines[i]);

      if (pointer > 99 || pointer < 0) {
        pointer = pointer % 100;
      }

      if (pointer == 0) zeroCount++;
    }

    return zeroCount;
  }

  Pair<String, int> toDirVal(String input) {
    final dir = input.substring(0, 1);
    final num = int.parse(input.substring(1));

    return Pair(dir, num);
  }

  int toVal(String input) {
    final dir = input.substring(0, 1);
    final num = int.parse(input.substring(1));
    if (dir == 'L') return num * -1;
    return num;
  }

  @override
  int solvePart2() {
    final content = parseInput();
    final lines = content.split('\n');
    // final lines = ['R51', 'L1', 'R100'];

    var pointer = 50;
    var zeroCount = 0;

    for (var i = 0; i < lines.length; i++) {
      final entry = toDirVal(lines[i]);
      if (entry.first == 'R') {
        print('Entry  ${entry.second}');
        for (var i = 0; i < entry.second; i++) {
          pointer++;
          if (pointer > 99) {
            pointer = 0;
            zeroCount++;
          }
          print('$pointer');
        }
      } else {
        print('Entry ${entry.second}');
        for (var i = 0; i < entry.second.abs(); i++) {
          pointer--;
          if (pointer < 0) {
            pointer = 99;
          }

          if (pointer == 0) {
            zeroCount++;
          }
          print('$pointer');
        }
      }
    }

    // 7371 too high 5473 too low. 6191 Wrong. 7241 Wrong. 6911 Wrong ?
    return zeroCount;
  }
}


import 'dart:io';

import '../utils/index.dart';

class Day03 extends GenericDay {
  Day03() : super(3);

  @override
  String parseInput() {
    final file = File('input/aoc03.txt');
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
    final lines = content.split('\n')..removeLast();

    var result = 0;

    for (final line in lines) {
      var highestFirst = 0;
      var indexfirst = 0;
      var highestSecond = 0;
      var indexSecond = 0;

      final chars = line.split('');
      for (var i = 0; i < chars.length - 1; i++) {
        if (int.parse(chars[i]) > highestFirst) {
          indexfirst = i;
          highestFirst = int.parse(chars[i]);
        }
      }

      for (var i = indexfirst + 1; i < chars.length; i++) {
        if (int.parse(chars[i]) > highestSecond && i != indexfirst) {
          indexSecond = i;
          highestSecond = int.parse(chars[i]);
        }
      }

      result += int.parse('$highestFirst$highestSecond');
    }

    return result;
  }

  @override
  int solvePart2() {
    final content = parseInput();
    final lines = content.split('\n')..removeLast();

    final batteries = lines.map(
          (line) => line.split('').map(int.parse).toList(),
    );
    var sum = 0;
    for (final line in batteries) {
      final joltage = int.parse(calculate(line, 12).join(''));
      sum += joltage;
    }

    return sum;
  }

  List<int> calculate(List<int> list, int requiredLength) {
    assert(requiredLength >= 0);
    if (requiredLength == 0) {
      return [];
    }
    final maxDigit = max(list)!;
    final indexOfMax = list.indexOf(maxDigit);
    assert(indexOfMax >= 0);
    final selectedDigits = <int>[maxDigit];
    if (indexOfMax < (list.length - 1)) {
      // max Digit is not last digit
      final sublist = list.sublist(indexOfMax + 1);
      final selectedDigitsFromSublist = calculate(
        sublist,
        requiredLength - selectedDigits.length,
      );
      selectedDigits.addAll(selectedDigitsFromSublist);
      if (selectedDigits.length == requiredLength) {
        return selectedDigits;
      }
    }
    final sublist = list.sublist(0, indexOfMax);
    if (sublist.isEmpty) {
      return selectedDigits;
    }
    final selectedDigitsFromSublist = calculate(
      sublist,
      requiredLength - selectedDigits.length,
    );
    return selectedDigitsFromSublist.followedBy(selectedDigits).toList();
  }
}


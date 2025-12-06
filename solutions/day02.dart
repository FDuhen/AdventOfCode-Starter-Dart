import 'dart:io';

import '../utils/index.dart';

class RangeDay02 {
  RangeDay02(this.start, this.end);

  final String start;
  final String end;

  int get startInt => int.parse(start);
  int get endInt => int.parse(end);

  List<String> getPairLengthItems() {
    final pairLengthItems = <String>[];

    var currentValInt = startInt;
    do {
      if (currentValInt.toString().length.isEven) {
        pairLengthItems.add(currentValInt.toString());
      }
      currentValInt++;
    } while (currentValInt != endInt + 1);

    return pairLengthItems;
  }

  List<String> getAllItems() {
    final items = <String>[];
    var currentValInt = startInt;
    do {
      if (currentValInt.toString().length > 1) {
        items.add(currentValInt.toString());
      }
      currentValInt++;
    } while (currentValInt != endInt + 1);

    return items;
  }
}

extension StringX on String {
  List<String> splitDay02() {
    final split = <String>[];
    final length = (this.length / 2).ceil();
    for (var i = 0; i < length + 1; i++) {
      split.add(substring(0, i));
    }

    return split;
  }
}

class Day02 extends GenericDay {
  Day02() : super(2);

  @override
  List<RangeDay02> parseInput() {
    final file = File('input/aoc02.txt');
    try {
      final content = file.readAsStringSync().split('\n').first;
      final rangesStr = content.split(',');
      final ranges = <RangeDay02>[];

      for (final range in rangesStr) {
        final data = range.split('-');
        if (data.length != 2) throw Exception('Parsing error');
        ranges.add(RangeDay02(data[0], data[1]));
      }

      return ranges;
    } catch (e) {
      return [];
    }
  }

  @override
  int solvePart1() {
    final input = parseInput();
    final data = <int>[];
    for (final entry in input) {
      for (final pairItem in entry.getPairLengthItems()) {
        final halfIndx = (pairItem.length/2).toInt();
        if (pairItem.substring(0, halfIndx) == pairItem.substring(halfIndx, pairItem.length)) {
          data.add(int.parse(pairItem));
        }
      }
    }

    return data.fold(0, (previousValue, element) => previousValue + element);
  }

  @override
  int solvePart2() {
    final input = parseInput();
    final data = <int>{};

    for (final entry in input) {
      for (final pairItem in entry.getAllItems()) {
        final subVals = pairItem.splitDay02();
        for (final check in subVals) {
          if (pairItem.replaceAll(check, '').isEmpty) {
            data.add(int.parse(pairItem));
            break;
          }
        }
      }
    }

    // 26202168596 too high
    return data.fold(0, (previousValue, element) => previousValue + element);
  }
}


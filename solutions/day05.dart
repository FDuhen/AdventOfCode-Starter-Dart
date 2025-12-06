import 'dart:io';

import '../utils/index.dart';
import '../utils/pair.dart';

class Day05Payload {
  List<Pair<int, int>> ranges = <Pair<int, int>>[];
  List<int> ids = <int>[];
}

/// Represents a range of numbers.
final class Range {
  /// Start of the range, inclusive.
  final int start;

  /// End of the range, inclusive.
  final int end;

  Range(this.start, this.end);

  /// The numer of values in this range.
  int get size => end - start + 1;

  /// Returns whether the given value is within the range.
  bool isInRange(int value) => value >= start && value <= end;

  /// Returns the intersection of this range with the given range.
  /// If the ranges do not intersect, returns null.
  Range? intersection(Range other) {
    final largestStart = start > other.start ? start : other.start;
    final smallestEnd = end < other.end ? end : other.end;

    if (largestStart > smallestEnd) {
      return null;
    }
    return Range(largestStart, smallestEnd);
  }

  /// Returns the union of this range with the given range. If the
  /// ranges do not intersect, returns null;
  Range? union(Range other) {
    if (intersection(other) == null) {
      return null;
    }

    final smallestStart = start < other.start ? start : other.start;
    final largestEnd = end > other.end ? end : other.end;
    return Range(smallestStart, largestEnd);
  }
}

class Day05 extends GenericDay {
  Day05() : super(5);

  @override
  Day05Payload parseInput() {
    final file = File('input/aoc05.txt');
    try {
      final content = file.readAsStringSync();
      final lines = content.split('\n')..removeLast();

      final ranges = <Pair<int, int>>[];
      final ids = <int>[];

      for (final line in lines) {
        if (line.isEmpty) {
          continue;
        } else if (line.contains('-')) {
          final l = line.split('-');
          ranges
            ..add(Pair(int.parse(l.first), int.parse(l.last)))
            ..sort((a, b) {
              return a.first.compareTo(b.first);
            });
        } else {
          ids
            ..add(int.parse(line))
            ..sort();
        }
      }

      final payload = Day05Payload()
        ..ranges = ranges
        ..ids = ids;

      return payload;
    } catch (e) {
      return Day05Payload();
    }
  }

  @override
  int solvePart1() {
    final payload = parseInput();

    var count = 0;
    for (final entry in payload.ids) {
      for (final range in payload.ranges) {
        if (entry > range.second) continue;
        if (entry < range.first) continue;
        if (entry > range.first && entry < range.second) {
          count++;
          break;
        }
      }
    }

    // 876 too high
    return count;
  }

  @override
  int solvePart2() {
    final payload = parseInput();

    var ranges = <Range>[];

    for (final range in payload.ranges) {
      ranges.add(Range(range.first, range.second));
    }

    // Iterate over the list of ranges, running a single pass combine
    // function until not more combinations can be made.
    var numRangesCombined = 1;
    while (numRangesCombined > 0) {
      final newRanges = singlePassCombineRanges(ranges);
      numRangesCombined = ranges.length - newRanges.length;
      ranges = newRanges;
    }

    // Return the sum of all of the range lengths.
    return ranges.map((range) => range.size).sum;
  }

  /// Takes a single pass through the list of ranges, and combines each
  /// range with the first intersecting range it finds.
  List<Range> singlePassCombineRanges(List<Range> ranges) {
    // Keep track of all of the unique isolated ranges during this pass.
    final isolatedRanges = <Range>[];

    for (final rangeToProcess in ranges) {
      var combinedWithExistingRange = false;
      for (final rangeToCompare in isolatedRanges) {
        // Check to see if these two ranges intersect. If so, just store the
        // combined range.
        final union = rangeToCompare.union(rangeToProcess);
        if (union != null) {
          isolatedRanges
            ..remove(rangeToCompare)
            ..add(union);
          combinedWithExistingRange = true;
          break;
        }
      }

      // If it didn't intersect, just add it to the isolated range list.
      if (!combinedWithExistingRange) {
        isolatedRanges.add(rangeToProcess);
      }
    }

    return isolatedRanges;
  }
}

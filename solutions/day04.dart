import 'dart:io';

import '../utils/grid.dart';
import '../utils/index.dart';
import '../utils/pair.dart';

class Day04 extends GenericDay {
  Day04() : super(4);

  @override
  String parseInput() {
    final file = File('input/aoc04.txt');
    try {
      final content = file.readAsStringSync();
      return content;
    } catch (e) {
      return '';
    }
  }

  @override
  int solvePart1() {
    const roll = '@';

    final content = parseInput();
    final grid = Grid.string(content, (e) => e);

    return _cleanGrid(grid, roll, 0).first;
  }

  @override
  int solvePart2() {
    const roll = '@';

    final content = parseInput();
    final grid = Grid.string(content, (e) => e);
    var tempGrid = grid;

    var res = 0;
    var previousRes = -1;

    while(previousRes != res){
      previousRes = res;
      final go = _cleanGrid(tempGrid, roll, res);
      res = go.first;
      tempGrid = go.second;
    }

    // Too high
    return res;
  }

  Pair<int, Grid<String>> _cleanGrid(Grid<String> grid, String roll, int res) {
    grid..every((x, y, e){
      if (grid.at(x, y) == roll) {
        var count = 0;
        grid.neighbours(x, y, (x, y, el) {
          if (el == roll) count++;
        },);

        if (count < 4) {
          grid.mark(x, y);
          res++;
        }
      }
    })

    ..every((x, y, e ){
      if (grid.highlights.contains((x, y)) && e == roll) {
        grid.put(x, y, '.');
      }
    });
    return Pair(res, grid);
  }
}


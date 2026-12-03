/*
PDBAD

=== PROBLEM ===

Determine how many squares are on the map

Rules:
- a square is 4 # that are evenly spaced apart
- smallest possible is a 2x2
- squares can share # as vertices

=== DATA ===

input: a string of '.' for ground and '#' for trees
intermediate:
  - an array of strings (for a grid)
  - row idx and col idx
output: a number of the total number of squares

=== BRAINSTORM ===

How to determine a square?
- check if all vertices are evenly spaced

- starting from the top left corner, iterate over the coordinates of the grid
- IF the current spot is a tree:
  - WHILE newCoordinate is on the grid:
    - check if 


=== DEBUG ===

answer is too high


*/

const TREE_MARK = '#';

function parseToGrid(string) {
  return string.split('\n');
}

function isOnGrid(grid, row, col) {
  return row >= 0 && row < grid.length &&
         col >= 0 && col < grid[row].length;
}

function determineSquareNum(grid) {
  let count = 0;

  for (let row = 0; row < grid.length; row++) {
    for (let col = 0; col < grid[row].length; col++) {
      let currentSpace = grid[row][col];
      if (!(currentSpace === TREE_MARK)) continue;

      for (let size = 1; isOnGrid(grid, row + size, col + size); size++) {
        let right = grid[row + size][col];
        let bottom = grid[row][col + size];
        let diagonal = grid[row + size][col + size];

        if ([right, bottom, diagonal].every(space => space === TREE_MARK)) {
          count++;
        }
      }
    }
  }

  return count;
}

function logExamples() {
  let grid1 = [ '#.#.#', '.....', '#.#.#', '.....', '#.#.#' ];
  let solution1 = determineSquareNum(grid1);
  console.log(solution1 === 5);
  
  let grid2 = [ '#####', '#####', '#####', '#####', '#####' ];
  let solution2 = determineSquareNum(grid2);
  console.log(solution2 === 30);

  let input3 = `#..#
.##.
.##.
#..#`;
  let grid3 = parseToGrid(input3);
  let solution3 = determineSquareNum(grid3);
  console.log(solution3 === 2);

  let input4 = `#...#
.....
..#.#
.....
#.#.#`;
  let grid4 = parseToGrid(input4);
  let solution4 = determineSquareNum(grid4);
  console.log(solution4 === 2);

  let input5 = `.##..
.##.#
.....
#.##.
..##.`;
  let grid5 = parseToGrid(input5);
  let solution5 = determineSquareNum(grid5);
  console.log(solution5 === 2);

  let input6 = `#.###
.##.#
##.##
.#.#.
.##.#`;
  let grid6 = parseToGrid(input6);
  let solution6 = determineSquareNum(grid6);
  console.log(solution6 === 1);
}

logExamples();

import { getInputText } from "../javascripts/import.js";
let input = await getInputText();
let grid = parseToGrid(input);
let solution = determineSquareNum(grid);
console.log(solution);

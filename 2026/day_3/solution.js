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
      if (currentSpace === TREE_MARK) continue;

      for (let size = 1; isOnGrid(grid, row + size, col + size); size++) {
        
      }

    }
  }

  return count;
}

import { getInputText } from "../javascripts/import.js";
let input = await getInputText();

let grid = parseToGrid(input);
console.log(grid);
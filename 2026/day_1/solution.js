/*
PDBAD

=== PROBLEM ===

Find the 3 most common IDs among a list of different IDs. Return their product

Rules:
- all IDs are numbers (strings of numbers)
- IDs are always 3 digits long

Questions:
- What to do about ties?
  - 

Example:

[57, 57, 55, 57, 76, 78, 57, 45, 43, 78, 43, 76, 43, 78, 57, 45, 57, 76, 43, 43, 76]

{ '43': 5, '45': 2, '55': 1, '57': 6, '76': 4, '78': 3 }

76 * 57 * 43

=== DATA ===

input: an array of strings
intermediate:
  - a tally hash
output: the product of the top 3 most common IDs on the list

=== BRAINSTORM ===

- generate a talley hash
- sort the hash by tally (decending)
- get the top 3 keys
- change them to numbers
- get their product

*/

import { getInputText } from "../javascripts/import.js";

function parseIds(input) {
  return input.split('\n').map(Number);
}

function tally(ids) {
  return ids.reduce((tally, id) => {
    tally[id] = (tally[id] || 0) + 1;
    return tally;
  }, {});
}

function topNIds(tally, n) {
  return Object.entries(tally).sort(([, a], [, b]) => {
    return b - a;
  })
  .slice(0, n)
  .map(([id]) => id);
}

function product(numsArr) {
  return numsArr.reduce((product, num) => num * product, 1);
}

let ids = parseIds(await getInputText());
let topThree = topNIds(tally(ids), 3);
let solution = product(topThree);
console.log(solution);


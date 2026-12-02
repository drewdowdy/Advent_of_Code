/*
PDBAD

=== PROBLEM ===

Sort the input program so that a maximum distance can be acheived.

=== BRAINSTORM ===

- change the input into an array
- based on current waypoint, determine the next best possible move
- take that best move from the array and append it
- repeat

alternate idea

use TRACK and the indices to determine the best order



*/

const TRACK = 'roygbv';

function getTotalDistance(program) {
  let distance = 0;
  let trackIdx = 0;

  for (let nextWaypoint of program) {
    do {
      distance++;
      trackIdx = (trackIdx + 1) % TRACK.length;
    } while (TRACK[trackIdx] !== nextWaypoint);
  }

  return distance;
}

function maxDistanceSort(program) {
  let bestOrder = TRACK[0] + TRACK.split('').slice(1).reverse().join('');
  let programArr = program.split('');
  
  programArr.sort((a, b) => {
    return bestOrder.indexOf(a) - bestOrder.indexOf(b);
  });

  return programArr.join('');
}

import { getInputText } from "../javascripts/import.js";
let input = await getInputText();

let sorted = maxDistanceSort(input);
let solution = getTotalDistance(sorted);
console.log(solution);

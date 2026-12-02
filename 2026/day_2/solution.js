/*
PDBAD

=== PROBLEM ===

Given a string of "roygbv", determine how far a robot will move, starting from a "r" waypoint

Rules:
- the robot moves to the next waypoint of the indicated color
- The track is always "roygbv" repeating

Questions:
- is the track of "roygbv" infinitely long?

Example

Input: obbvb
Track: roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
 ^ move 1 to o

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
    ^ move 3 to b

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
          ^ move 6 to b

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
           ^ move 1 to v

roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv
                ^ move 5 to b

Total distance: 16

=== DATA ===

input: a string of waypoints for the robot to move to (program)
intermediate:
  - a string for the track "roygbv"
  - a variable "distance" to track how many far the robot has gone
output: a number that is the total number of waypoints that the robot passes over

=== BRAINSTORM ===

- how to iterate over the track "roygbv" and loop back?
  - modulo
  - (currentIdx + step) % string.length --> newIdx

- for each char in program (nextWaypoint)
  - while track[currentIdx] isn't nextWaypoint
    - increment totalDistance
    - currentIdx = (currentIdx + 1) % track.length

=== DEBUG ===

- solution is too low
- when the correct waypoint is found, we need to take another step to prevent 
  - use do/while instead of while (for first step)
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

import { getInputText } from "../javascripts/import.js";
let input = await getInputText();

let solution = getTotalDistance(input);
console.log(solution);

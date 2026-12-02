import { getTodaysInput } from "../javascripts/import.js";

let input = await getTodaysInput();
let inputArr = input.split('\n');

function makeTally() {
  return inputArr.reduce((tally, id) => {
    tally[id] = (tally[id] || 0) + 1;
    return tally;
  }, {});
}

function getSortedEntries(tally) {
  return Object.entries(tally).sort((a, b) => {
    return a[1] - b[1]; // changed to ascending
  });
}

function main() {
  let tally = makeTally();
  let sorted = getSortedEntries(tally);
  let bottomThreeEntries = sorted.slice(0, 3);
  let bottomIds = bottomThreeEntries.map(entry => Number(entry[0]));
  
  let solution = bottomIds.reduce((product, id) => id * product, 1);
  console.log(solution);
}

main();

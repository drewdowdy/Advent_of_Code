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

function bottomNIds(tally, n) {
  return Object.entries(tally).sort(([, a], [, b]) => {
    return a - b;
  })
  .slice(0, n)
  .map(([id]) => id);
}

function product(numsArr) {
  return numsArr.reduce((product, num) => num * product, 1);
}

let ids = parseIds(await getInputText());
let topThree = bottomNIds(tally(ids), 3);
let solution = product(topThree);
console.log(solution);
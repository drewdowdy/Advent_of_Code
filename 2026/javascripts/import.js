import { readFile } from 'node:fs/promises';

async function getTodaysInput() {
  let input;
  try {
    input = await readFile('input.txt', 'utf8');
  } catch (err) {
    console.error('Error reading file:', err);
  }

  return input;
}

export {getTodaysInput};

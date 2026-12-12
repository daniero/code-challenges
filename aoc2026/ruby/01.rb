input = File
  .readlines('../input-01.txt')
  .map(&:to_i)

pp input
  .tally
  .max_by(3) { it.last }
  .map { it.first }
  .reduce(:*)

pp input
  .tally
  .min_by(3) { it.last }
  .map { it.first }
  .reduce(:*)


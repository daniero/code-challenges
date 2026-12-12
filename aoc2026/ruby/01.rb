input = File
  .readlines('../input-01.txt')
  .map(&:to_i)

by_tally = input
  .tally
  .sort_by { it.last }
  .map { it.first }

p by_tally.last(3).reduce(:*)
p by_tally.first(3).reduce(:*)

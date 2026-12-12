input = File
  .readlines('../input-06.txt')
  .map { it.scan /\d+/ }

grid = Hash.new { |h,k| h[k] = [] }

input.each do |from, *to|
  to.each do
    grid[from] << it
    grid[it] << from
  end
end


grid_size = Math.sqrt(grid.size).to_i
middle = grid_size / 2

# Find corner light:
id,_ = grid.find { |_, neighbours| neighbours.size == 2 }
visited = Set[id]

middle.times do
  ns = grid[id].to_set - visited
  nns = ns.map { grid[it].to_set }
  common = nns.reduce(&:intersection)

  diagonal = common - visited
  ns.each { visited.add it }
  nns.flat_map(&:to_a).flatten.each { visited.add it }
  id = diagonal.first
end

puts id

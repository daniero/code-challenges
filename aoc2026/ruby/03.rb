input = File
  .readlines('../input-03.txt')
  .map(&:chomp)
  .map(&:chars)

trees = Set[]

input.each_with_index do |line, y|
  line.each_with_index do |c, x|
    trees << [x,y] if c == "#"
  end
end

# Part 1
pp trees.sum { |x,y|
  inline = trees.select { |tx,ty| ty == y && tx > x }
  inline.count { |tx,ty|
    dist = tx-x
    trees.include?([x,y+dist]) &&
    trees.include?([tx,y+dist])
  }
}


# Part 2
pp trees.sum { |x,y|
  inline = trees.select { |tx,ty| ty >= y && tx > x }
  inline.count { |tx,ty|
    dist_x = tx-x
    dist_y = ty-y
    trees.include?([x-dist_y,y+dist_x]) &&
    trees.include?([tx-dist_y,ty+dist_x])
  }
}



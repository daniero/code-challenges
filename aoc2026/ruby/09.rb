input = File
  .readlines("../input-09.txt")
  .map { it.chomp.chars }

def get_connections(grid, y, x)
  [
    [y-1, x], # up
    [y, x+1], # right
    [y+1, x], # down
    [y, x-1], # left
  ].map.with_index { |(ny,nx),d|
    next false unless ny >= 0 && ny < grid.size && nx >= 0 && nx < grid[y].size

    case grid[ny][nx]
    when '#'; false
    when '.'; nil
    when "|"; d == 0 || d == 2
    when "-"; d == 1 || d == 3
    when 'F'; d == 0 || d == 3
    when '7'; d == 0 || d == 1
    when 'J'; d == 2 || d == 1
    when 'L'; d == 2 || d == 3
    end
  }
end


loop do
  puts
  puts input.map(&:join)
  changes = false

  input.each_with_index do |line, y|
    break if changes
    line.each_with_index do |char, x|
      next unless char == '.'

      change = true
      connections = get_connections(input, y, x)
      new_tile =
        case connections
        in [true,_,true,_] | [_,false,_,false]; "|"
        in [_,true,_,true] | [false,_,false,_]; "-"
        in [_,true,true,_] | [false,_,_,false]; 'F'
        in [_,_,true,true] | [false,false,_,_]; '7'
        in [true,_,_,true] | [_,false,false,_]; 'J'
        in [true,true,_,_] | [_,_,false,false]; 'L'
        else; next
        end

      input[y][x] = new_tile
      changes ||= change
      break if changes
    end
  end

  break unless changes
end




puts
puts
pp input.each_with_index.sum { |line, y|
  line.each_with_index.sum { |char, x|
    base =
      case char
      when '|'; 2
      when '-'; 3
      when 'F'; 5
      when '7'; 7
      when 'L'; 11
      when 'J'; 13
      else; 0
      end
    base * ( (1+y) + x*1000 )
  }
}

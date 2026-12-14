input = File
  .readlines(ARGV[0] || "../input-09.txt")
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


CLEAR = "\e[2J\e[H"
GREEN = "\e[31m"    # actually red, but i like that they all align
BLACK = "\e[0;30m"
RESET = "\e[0m"

def print_grid(grid)
  print CLEAR
  puts grid.map { it.join.gsub '.', "#{BLACK}.#{RESET}" }
  $stdout.flush
  move_cursor grid.size, grid.first.size
  print "\nPart 1:"
end

def move_cursor(y, x)
  print "\e[#{y + 1};#{x + 1}H"
end

def update(grid, coords, part1, part2 = part1, previous_coords = [])
  previous_coords.each do |y, x|
    move_cursor(y, x)
    print grid[y][x]
  end

  coords.each do |y, x|
    move_cursor(y, x)
    print "#{GREEN}#{grid[y][x]}#{RESET}"
  end

  move_cursor grid.size+1, 0
  print "Part 1: #{part1}\nPart 2: #{part2}"
end

def cost(char, y, x)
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
end

def sum(input) = input.each_with_index.sum { |line, y|
  line.each_with_index.sum { |char, x|
    cost(char,y,x)
  }
}



print_grid(input)
tail = []

part1 = sum input
part2 = part1

loop do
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


      if change
        changes = true
        input[y][x] = new_tile
        part1 += cost(new_tile, y, x)
        part2 = part1

        sleep 0.001
        tail << [y,x]
        reset = tail.shift(tail.length > 250 ? 1 : 0)
        update(input, [[y,x]], part1, part2, reset)
      end
    end
  end

  break unless changes
end

move_cursor input.size+3, 0


input = File.readlines('../input-07.txt')

def solve input
  grid = Hash.new

  set = -> x,y {
    puts "#{x} : #{y.join ?,}" unless grid[x]
    grid[x] = y
  }

  loop do
    input.each do |line|
      case line
      when /(\w+) is at (\d+),(\d+)/
        set.call $1 , [$2.to_i, $3.to_i]
      when /(\w+) is ([+-]\d+),([+-]\d+) from (\w+)/
        x,y = grid[$4]
        next unless x
        set.call $1 , [x+$2.to_i, y+$3.to_i]
      when /(\w+) is between (\w+) and (\w+)/
        x1,y1 = grid[$2]
        x2,y2 = grid[$3]
        next unless x1 && x2
        set.call $1 , [(x1+x2)/2, (y1+y2)/2]
      else
        raise "Huh? " + line
      end
    end
  
    return grid["SHOVEL"] if grid["SHOVEL"]
  end
end

solve input

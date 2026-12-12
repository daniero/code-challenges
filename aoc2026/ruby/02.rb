input = File.read('../input-02.txt').chomp
colors = "roygbv".chars.cycle
dist = 0

# In case our program starts with "r":
colors.next

input.chars.each do |c|
  loop do
    dist += 1
    break if colors.next == c
  end
end

puts dist

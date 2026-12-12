input = File.read('../input-02.txt').chomp
colors = "roygbv".chars.cycle
dist = 0

# Part 1
# In case our program starts with "r":
colors.next

input.chars.each do |c|
  loop do
    dist += 1
    break if colors.next == c
  end
end

puts dist


# Part 2
colors = "roygbv".chars.cycle
sorted = input.chars.sort_by { "rvbgyo".index(it) }
dist = 0

# In case our program starts with "r":
colors.next

sorted.each do |c|
  loop do
    dist += 1
    break if colors.next == c
  end
end

puts dist

input = File
  .read("../input-08.txt")
  .scan(/(?<=: )\w+/)

seed = input[0]
start = input[1].to_i
length = input[2].to_i


0.step do |i|
  puts seed << seed[i, i+1].reverse
  break if seed.length >= start+length
end

puts seed[start-1,length]

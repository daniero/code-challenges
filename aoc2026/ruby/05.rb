def press button, val
  case button
  when /^\d+$/
    if val == 0
      $&.to_i
    else
      "#{val}#$&".to_i
    end
  when /\*(\d+)/
    val * $1.to_i
  when /\/(\d+)/
    val / $1.to_i
  when /(\d+)->(\d+)/
    val.to_s.gsub($1, $2).to_i
  when /oct/
    val.to_s(8).to_i(10)
  when /bksp/
    val / 10
  else
    raise "oops"
  end
end


print "Part 1 : "

buttons = File
  .read('../input-05.txt')
  .scan(/(?<=\[).*?(?=\])/)

p [*0..3].flat_map { |n|
  buttons.repeated_permutation(n).map { |perm|
    perm.reduce(0) { |val, button| press button, val }
  }
}.uniq.sum



print "Part 2 : "

found = Set[]
queue = [0]

until queue.empty?
  val = queue.pop
  next unless found.add? val

  buttons.each { |button|
    new_val = press(button, val)
    queue << new_val unless new_val > 9999
  }
end

p found.sum

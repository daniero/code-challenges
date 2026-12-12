input = File
  .readlines('../input-04.txt')
  .map(&:chomp)
  .map(&:chars)

def match input, code
  code.zip(input.cycle).all? { |b,a|
    a == b || b == ??
  }
end

def solve code
  colors = "roygbv".chars

  1.step.find { |n|
    colors.repeated_permutation(n).any? { |perm|
      match perm, code
    }
  }
end


print "PART 1: "
p input.sum { solve it }

print "PART 2: "
p solve input.join.chars

input = File
  .readlines('../input-04.txt')
  .map(&:chomp)
  .map(&:chars)

def match input, code
  code.zip(input.cycle).all? { |b,a|
    a == b || b == ??
  }
end

colors = "roygbv".chars

p input.sum { |code|
  1.step.find { |n|
    colors.repeated_permutation(n).any? { |perm|
      match perm, code
    }
  }
}

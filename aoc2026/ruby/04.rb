input = File
  .readlines('../input-04.txt')
  .map(&:chomp)
  .map(&:chars)

def solve code
  1.step.find { |n|
    padding = [??] * (n - code.length % n)

    (code + padding)
      .each_slice(n)
      .to_a
      .transpose
      .all? { (it - [??]).uniq.size <= 1 }
  }
end


print "PART 1: "
p input.sum { solve it }

print "PART 2: "
p solve input.join.chars

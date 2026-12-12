next_color = {'r' => 'o', 'o' => 'y', 'y' => 'g', 'g' => 'b', 'b' => 'v', 'v' => 'r'}
color = 'r'
dist = 0
File.read("input-large.txt").chomp.each_char do |p|
  loop do
    dist += 1
    color = next_color[color]
    break if color == p
  end
end

puts dist

# 16 - input-small.txt answer
# 3840 - input-large.txt answer

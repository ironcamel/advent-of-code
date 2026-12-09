nums = File.readlines('input-large.txt').map(&:to_i)
p nums.tally.sort_by { |_num, cnt| -cnt }.first(3).reduce(1) { |product, (num, _cnt)| product * num }

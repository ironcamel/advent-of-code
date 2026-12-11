lines = File.readlines("input-large.txt").map(&:strip)

ans = lines.reduce(2026) do |acc, line|
  m = line.match(/acc = (?<exp>\S+ [+-] \S+)( if acc (?<if_op>.) (?<if_val>\S+))?/)
  if m.named_captures['if_op']
    op = m.named_captures['if_op']
    val = m.named_captures['if_val'].to_i
    case op
    when "<"
      next acc if acc >= val
    when ">"
      next acc if acc <= val
    end
  end
  eval m.named_captures['exp']
end

puts ans

# 3545 - input-small.txt answer
# 2202994580 - input-large.txt answer

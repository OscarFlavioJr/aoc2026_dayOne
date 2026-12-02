ids = File.readlines("list.txt").map(&:strip).reject(&:empty?)
top3 = ids.tally.sort_by { |_, count| -count }.first(3).map(&:first).map(&:to_i)
puts "Top 3 IDs: #{top3.join(', ')}"
puts "Product: #{top3.reduce(:*)}"
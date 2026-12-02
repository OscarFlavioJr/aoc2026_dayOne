ids = File.readlines("list.txt").map(&:strip).reject(&:empty?)
bottom3 = ids.tally.sort_by { |_, count| count }.first(3).map(&:first).map(&:to_i)
puts "Bottom 3 IDs: #{bottom3.join(', ')}"
puts "Product: #{bottom3.reduce(:*)}"

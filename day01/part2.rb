left_list = []
right_list = []

# Read each line, one by one
File.foreach('./input.txt') do |line|
  # Split the string by whitespace (split without argument)
  # and converts each value to integer
  left_id, right_id= line.split.map(&:to_i)
  left_list << left_id
  right_list << right_id
end

left_list.sort! # The ! forces an in-place mutation in the array.
right_list.sort!

similarity_score = 0
count_by_id = right_list.tally # Returns a pair-value object with the count for each value. Only Ruby 2.7+.

left_list.each do |left_id|
  similarity_score += (count_by_id[left_id] || 0) * left_id
end

p similarity_score
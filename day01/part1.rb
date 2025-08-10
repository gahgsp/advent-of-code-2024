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

total_distance = 0
left_list.each_with_index do |left_id, index|
  total_distance += (left_id - right_list[index]).abs
end

p total_distance
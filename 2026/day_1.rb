inputs = File.readlines("day_1_input.txt", chomp: true)
input_counts = inputs.tally

sort_inputs = input_counts.sort_by { |input_value, input_count| input_count }

sorted_top_3 = sort_inputs.last(3)

sorted_top_3_values = sorted_top_3.map { |input_value, count| input_value.to_i }

product_value = sorted_top_3_values.reduce { |x, y| x*y }

puts "part 1 result: #{product_value}"

sorted_first_3_values = sort_inputs.first(3).map { |x, y| x.to_i }

product_value = sorted_first_3_values.reduce { |x, y| x*y }

puts "part 2 result: #{product_value}"

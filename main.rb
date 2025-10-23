# frozen_string_literal: true
require_relative 'bag.rb'
require_relative 'csv_parser.rb'

puts("Adding 1 and 2 to bag: ")
test_bag = Bag.new
test_bag.add(1)
test_bag.add(2)
puts(test_bag.frequencies)
puts("Adding 3 and 2 to bag: ")
test_bag.add(3)
test_bag.add(2)
puts(test_bag.frequencies)

puts("Sorted bag: ")
p test_bag.to_a.sort
puts("Bag size: ")
p test_bag.size
puts("Bag median: ")
puts(test_bag.median)

puts("Bag map (x*2) test: ")
p test_bag.map {|x| x * 2}
puts("Bag select (x>2) test: ")
p test_bag.select {|x| x > 2}

puts("CSV Parser test: ")
parser = CSVParser.new
parser.parse_csv_stream('test.csv', {
  'Dec1' => :decimal,
  'Dec2' => :decimal,
  'Int' => :int,
  'Dec3' => :decimal,
}) do |row|
  puts row.inspect
end
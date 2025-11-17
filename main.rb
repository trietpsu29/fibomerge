require_relative 'lib/fibonacci'
require_relative 'lib/merge_sort'

loop do
  puts 'Choose an option: 1. Fibonacci  2. Sort'
  choice = gets.chomp.to_i

  if choice == 1
    puts 'Enter the number of elements in the sequence:'
    num = gets.chomp.to_i
    puts "Sequence using iteration: #{fibs(num)}"
    puts "Sequence using recursion: #{fibs_rec(num)}"
  else
    puts 'Enter your array (space-separated values):'
    arr = gets.chomp.split(' ')
    puts "Sorted array: #{merge_sort(arr, 0, arr.length - 1)}"
  end
end

require_relative "data"

puts "3 most commons:"
puts DATA.split("\n").map{|i| i.to_i}.tally.sort_by{|i, n| n}.last(3).map{|i,n| i}.reduce(&:*)

puts "---------"

puts "3 less commons:"
puts DATA.split("\n").map{|i| i.to_i}.tally.sort_by{|i, n| n}.first(3).map{|i,n| i}.reduce(&:*)

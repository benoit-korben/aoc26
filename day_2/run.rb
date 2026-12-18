require_relative "data"
DATA = "rybryb"

a = ("roygbv" * 5000 ).split("")[1..-1]
a = "roygbvroygbvroygbvroygbvroygbvroygbvroygbvroygbv"

path = DATA.split("")
############ PART 2 ###########
data_bis = path[0]


######### PART 1 ##########

l = 0
path.each do |i|
  index = a.find_index(i)
  l += index + 1
  a = a[(index + 1)..-1]
end

puts "length:"
puts l

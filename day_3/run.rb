require_relative "data"

a = DATA.split("\n")
squares = 0

a.each_with_index do |x_line, y_1|
  x_line.split("").each_with_index do |n, x_1|
    next if n != "#"
    ((x_1 + 1)...a.first.size).each do |x_2|
      next if x_line[x_2] != "#"
      ((y_1 + 1)...a.size).each do |y_2|
        squares += 1 if (x_2 - x_1) == (y_2 - y_1) &&
                        a[y_2][x_1] == "#" &&
                        a[y_2][x_2] == "#"
      end
    end
  end
end

puts squares

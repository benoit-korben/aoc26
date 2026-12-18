DATA = "rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???"

a = DATA.split("\n")[0]
test = []
a.length.times do |i|
  next if i == 0
  test << a.slice(0,i)
end

test = ["r", "rg", "rgb", "rgbr", "rgbrg", "rgbrgb", "rgbrgbr", "rgbrgbrg", "rgbrgbrgb"]

count = 0
test.each do |sample|
  if (sample * a.length).include?(a)
    count = sample.length
    break
  end
end

puts count

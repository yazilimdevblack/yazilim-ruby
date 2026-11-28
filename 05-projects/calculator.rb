puts "Yazilim Ruby - Simple Calculator"

print "First number: "
first = gets.chomp.to_f

print "Operator (+, -, *, /): "
operator = gets.chomp

print "Second number: "
second = gets.chomp.to_f

result = case operator
         when "+"
           first + second
         when "-"
           first - second
         when "*"
           first * second
         when "/"
           if second.zero?
             "Cannot divide by zero."
           else
             first / second
           end
         else
           "Unknown operator."
         end

puts "Result: #{result}"

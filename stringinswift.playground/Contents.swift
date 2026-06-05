let day = "Monday"
print ("today \(day)")
let hour = "1"
let minutes = "48"
let period = "AM"
var time = hour + ":" + minutes + " " + period
print ("current time \(time)")
print("the \(time) on \(day)")
let timezon = "GMT+05:30"
time += "\(timezon)"
print("the \(time)")
let shortd = day.prefix(3)
print("the \(time) on \(shortd)")


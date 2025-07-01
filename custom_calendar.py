
import custom_calendar
calendar = {
    1: "Monday",
    2: "Tuesday",
    3: "Wednesday",
    4: "Thursday",
    5: "Friday",
    6: "Saturday",
    7: "Sunday"
}


def day_from_number(day_number):
    if day_number not in range(1,7):
        return 
    else:
     return calendar[day_number]
    
def day_to_number(day):
    if day not in calendar.values():  
        return 
    else:
         for number, name in calendar.items():
             if name == day:
                return number
    
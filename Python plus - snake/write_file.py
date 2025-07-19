import datetime as dt

def to_do(input):
    
    with open("output.txt", "w", encoding="utf-8") as f:
        for date_obj, task in input:
            weekday = date_obj.strftime("%A")
            day     = date_obj.strftime("%d")
            month   = date_obj.strftime("%B")
            year    = date_obj.strftime("%Y")
            line    = f"{weekday} {day} {month} {year}: {task}\n"
            f.write(line)

    
    
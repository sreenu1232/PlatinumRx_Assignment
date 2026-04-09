def convert_minutes(total_minutes):
    hours = total_minutes // 60
    minutes = total_minutes % 60

    if hours == 0:
        return f"{minutes} minutes"
    elif hours == 1:
        return f"{hours} hr {minutes} minutes"
    else:
        return f"{hours} hrs {minutes} minutes"


test_cases = [130, 110, 60, 45, 0, 200, 61]

for mins in test_cases:
    print(f"{mins} minutes -> {convert_minutes(mins)}")

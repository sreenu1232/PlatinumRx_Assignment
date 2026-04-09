def remove_duplicates(input_string):
    result = ""
    for char in input_string:
        if char not in result:
            result += char
    return result


test_cases = ["programming", "aabbcc", "hello world", "abcabc", "Mississippi"]

for s in test_cases:
    print(f'"{s}" -> "{remove_duplicates(s)}"')

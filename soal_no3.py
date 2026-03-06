def sort_even_then_odd_desc(numbers):
    # pisahkan angka genap dan ganjil
    even_numbers = [n for n in numbers if n % 2 == 0]
    odd_numbers = [n for n in numbers if n % 2 != 0]

    # urutkan descending
    even_numbers.sort(reverse=True)
    odd_numbers.sort(reverse=True)

    # gabungkan
    return even_numbers + odd_numbers


# input
input_array = [3, 2, 5, 1, 8, 9, 6]

# panggil function
result = sort_even_then_odd_desc(input_array)

print("Input :", input_array)
print("Output:", result)
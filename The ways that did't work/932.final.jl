# بررسی زوج بودن تعداد رقم‌ها
function is_even_digit(n)
    return length(string(abs(n))) % 2 == 0
end

# تقسیم عدد به دو بخش، فقط در صورتی که قسمت دوم با صفر شروع نشه
function valid_split_number(x)
    s = string(abs(x))
    mid = div(length(s), 2)
    part1_str = s[1:mid]
    part2_str = s[mid+1:end]

    # بررسی شروع نشدن با صفر
    if startswith(part2_str, "0")
        return nothing
    end

    part1 = parse(Int, part1_str)
    part2 = parse(Int, part2_str)
    return part1, part2
end

# جمع دو بخش و به توان 2 رساندن
function custom_sum(x)
    parts = valid_split_number(x)
    if parts === nothing
        return nothing
    end
    a, b = parts
    return (a + b)^2
end

# بررسی عدد Kaprekar و جمع آن‌ها
function find_kaprekar_numbers(start_range::Int, end_range::Int)
    total = 0
    results = []

    for n in start_range:end_range
        if is_even_digit(n)
            result = custom_sum(n)
            if result === n
                push!(results, n)
                total += n
            end
        end
    end

    return results, total
end

# اجرای برنامه روی بازه‌ای از اعداد
@time begin
    kaprekars, sum_of_kaprekars = find_kaprekar_numbers(10000000, 99999999)
    println("Kaprekar Numbers: ", kaprekars)
    println("Sum: ", sum_of_kaprekars) 
end


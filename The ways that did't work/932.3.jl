# تعیین اینکه عدد زوج رقمیه یا فرد رقمی
function firstnumbers(n)
    return length(string(abs(n))) % 2 == 0
end

# عدد خروجی رو به دو بخش تقسیم کنه
function split(x)
    s = string(abs(x))
    mid = div(length(s), 2)
    part1 = parse(Int, s[1:mid])
    part2 = parse(Int, s[mid+1:end])
    return part1, part2
end

# جمع دو عدد خروجی و توان دو رساندن آنها 
function custom(x)
    a, b = split(x)
    return (a + b)^2
end

# بررسی عدد Kaprekar و جمع آن‌ها
function find_kaprekar_numbers(start_range::Int, end_range::Int)
    total = 0
    results = []

    for n in start_range:end_range
        if is_even_digit(n)
            result = custom(n)
            if result == n
                push!(results, n)
                total = total + n
            end
        end
    end

    return results, total
end

# اجرای برنامه روی بازه‌ای از اعداد
@time begin
kaprekars, sum_of_kaprekars = find_kaprekar_numbers(1, 9999999999)
println("Kaprekar Numbers: ", kaprekars)
println("Sum: ", sum_of_kaprekars)
end

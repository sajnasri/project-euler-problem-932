# بررسی زوج بودن تعداد رقم‌ها
function is_even_digit(n)
    n == 0 && return false
    len = floor(Int, log10(n)) + 1
    return len % 2 == 0
end

# تقسیم عدد به دو بخش بدون تبدیل به رشته
function valid_split_number(x)
    x < 10 && return nothing  # کمترین عدد ممکن دو رقمیه

    len = floor(Int, log10(x)) + 1
    mid = len ÷ 2
    divisor = 10^mid

    part1 = x ÷ divisor
    part2 = x % divisor

    # بررسی اینکه بخش دوم با صفر شروع نمی‌کنه
    if part2 < 10^(mid - 1)
        return nothing
    end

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
    results = Int[]

    for n in start_range:end_range
        is_even_digit(n) || continue
        result = custom_sum(n)
        result === n && (push!(results, n); total += n)
    end

    return results, total
end

# اجرای برنامه
@time begin
kaprekars1, sum1 = find_kaprekar_numbers(10, 99)
kaprekars2, sum2 = find_kaprekar_numbers(1000, 9999)
kaprekars3, sum3 = find_kaprekar_numbers(100000, 999999)
kaprekars4, sum4 = find_kaprekar_numbers(10000000, 99999999)
kaprekars5, sum5 = find_kaprekar_numbers(1000000000, 9999999999)
kaprekars6, sum6 = find_kaprekar_numbers(100000000000, 999999999999)
kaprekars7, sum7 = find_kaprekar_numbers(10000000000000, 99999999999999)
kaprekars8, sum8 = find_kaprekar_numbers(1000000000000000, 9999999999999999)

# ترکیب نتایج
all_kaprekars = vcat(kaprekars1, kaprekars2, kaprekars3, kaprekars4, kaprekars5, kaprekars6, kaprekars7, kaprekars8)
total_sum = sum1 + sum2 + sum3 + sum4 + sum5 + sum6 + sum7 + sum8

println("Kaprekar Numbers: ", all_kaprekars)
println("Sum: ", total_sum)
end

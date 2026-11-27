using Base.Threads

# بررسی زوج بودن تعداد رقم‌ها
function is_even_digit(n::Int)
    n == 0 && return false
    len = floor(Int, log10(n)) + 1
    return len % 2 == 0
end

# تقسیم عدد به دو بخش بدون تبدیل به رشته
function valid_split_number(x::Int)
    x < 10 && return nothing
    len = floor(Int, log10(x)) + 1
    mid = len ÷ 2
    divisor = 10^mid

    part1 = x ÷ divisor
    part2 = x % divisor

    if part2 < 10^(mid - 1)
        return nothing
    end

    return part1, part2
end

# جمع دو بخش و به توان 2 رساندن
function custom_sum(x::Int)
    parts = valid_split_number(x)
    if parts === nothing
        return nothing
    end
    a, b = parts
    return (a + b)^2
end

# نسخه موازی‌شده برای پیدا کردن اعداد Kaprekar
function find_kaprekar_numbers_parallel(start_range::Int, end_range::Int)
    results = Vector{Int}()
    total = Ref(0)
    lock_obj = ReentrantLock()

    @threads for n in start_range:end_range
        if is_even_digit(n)
            result = custom_sum(n)
            if result === n
                lock(lock_obj) do
                    push!(results, n)
                    total[] += n
                end
            end
        end
    end

    return results, total[]
end

# اجرای نهایی
@time begin
    println("Number of threads: ", Threads.nthreads())

    # بررسی اعداد 2 تا 16 رقمی
    k10,  s10  = find_kaprekar_numbers_parallel(10000000000000, 99999999999999)
    
    
    all_kaprekars = vcat(k10)
    total_sum = s10

    println("Kaprekar Numbers: ", all_kaprekars)
    println("Total Sum: ", total_sum)
end

function is_2025_number(n)
    s = string(n)
    for i in 1:length(s)-1
        a_str = s[1:i]
        b_str = s[i+1:end]
        
        # Skip if b has leading zeros (except single zero)
        if length(b_str) > 1 && b_str[1] == '0'
            continue
        end
        
        a = parse(Int, a_str)
        b = parse(Int, b_str)
        
        if (a + b)^2 == n
            return true
        end
    end
    return false
end

function find_2025_numbers(max_digits)
    max_num = 10^max_digits - 1
    max_sum = isqrt(max_num)
    numbers = Set{Int}()  # Using Set to avoid duplicates
    
    for s in 1:max_sum
        n = s^2
        if n > max_num
            continue
        end
        if is_2025_number(n)
            push!(numbers, n)
        end
    end
    
    return sort(collect(numbers))
end

function T(max_digits)
    numbers = find_2025_numbers(max_digits)
    return sum(numbers)
end

# Verification
println("T(4) = ", T(4))  # Should output 5131

# Calculate T(16)
println("Calculating T(16)...")
@time begin
    result = T(16)
    println("T(16) = ", result)
end
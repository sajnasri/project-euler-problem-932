function projecteuler(n_range, c)
    results = Int[]
    for n in n_range
        for a in c
            for b in c
                if length(string(a)) != length(string(b))
                    continue
                end
                num = a * 10^n + b
                if num == (a + b)^2
                    push!(results, num)
                end
            end
        end
    end
    return results, sum(results)
end

@time begin
    # مثال استفاده:
    numbers, total = projecteuler(1:2, 1:9999)
    println("Numbers: ", numbers)
    println("Sum: ", total)
end


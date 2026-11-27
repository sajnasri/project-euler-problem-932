function projecteuler(n,c)
    count = 0
    for a in c
        for b in c
            if a*10^n + b == (a + b)^2
                count = count + (a*10^n + b)
            end
        end
    end
    return count
    return a*10^n + b
end
projecteuler(2,1:100000)

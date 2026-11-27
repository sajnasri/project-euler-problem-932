# تعیین اینکه عدد زوج رقمیه یا فرد رقمی
function firstnumber(n)
    a = length(string(abs(n)))
    if a % 2 == 0
        return n
    else
        return nothing
    end
end
firstnumber(81)

# عدد خروجی رو به دو بخش تقسیم کنه
function split(x)
    s = string(abs(x))  
    n = length(s)
    mid = div(n, 2)
    
    part1 = parse(Int, s[1:mid])         
    part2 = parse(Int, s[mid+1:end])   

    return part2, part1  
end
split(2025)

# جمع دو عدد خروجی 
function sum(x)
    a , b = split(x)
    return (a + b)^2
end
sum(2025)

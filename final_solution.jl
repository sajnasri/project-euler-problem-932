#b²+(2a-1)b+(a²-10ⁿa)=0
#b²+pb+q=0

function quadratic(n,a)
    p  = 2a-1
    q  = a^2-(10^n)a
    Δ  = p^2-4q
    √Δ = sqrt(Δ)
    b  = (-p+√Δ)/2
    
    if b!=round(b)
        return nothing  
    end
    if Int(b) >= 10^(n-1)
        return (10^n)a + Int(b)
    end

end

@time begin
    results = [quadratic(n,a) for n in 1:8, a in 1:99999999 if quadratic(n,a) !== nothing]
    println("numbers: ",results)
    println("sum: ",sum(results))
    println(length(results))
end
# Project Euler — Problem 932: 2025

![Project Euler Problem 932](images/problem-932.png)

**Problem:** [2025 — Project Euler #932](https://projecteuler.net/problem=932)

**Language:** Julia  
**Development Environments:** Pluto.jl and Visual Studio Code

---

## 1. Problem Description

For the year 2025, we have:

\[
2025 = (20+25)^2
\]

Given two positive integers \(a\) and \(b\), their concatenation \(ab\) is called a **2025-number** if:

\[
ab = (a+b)^2
\]

Here, \(ab\) represents the concatenation of the decimal representations of \(a\) and \(b\), not their multiplication.

For example:

- \(2025 = (20+25)^2\)
- \(3025 = (30+25)^2\)
- \(81 = (8+1)^2\)

However, 9801 is not a 2025-number because concatenating 98 and 1 gives 981, not 9801.

Let \(T(n)\) denote the sum of all 2025-numbers with \(n\) digits or fewer.

We are given:

\[
T(4)=5131
\]

**The objective is to find:**

\[
\boxed{T(16)}
\]

---

## 2. Mathematical Approach

The main idea is to transform the original condition into a quadratic equation and use its discriminant to identify valid integer solutions.

Since \(b\) contains exactly \(n\) digits, concatenating \(a\) and \(b\) can be expressed mathematically as:

\[
ab = a \times 10^n+b
\]

According to the definition of a 2025-number:

\[
a\times 10^n+b=(a+b)^2
\]

Expanding the right-hand side:

\[
a\times 10^n+b=a^2+2ab+b^2
\]

Rearranging the equation gives:

\[
\boxed{b^2+(2a-1)b+(a^2-10^na)=0}
\]

This is a quadratic equation in terms of \(b\).

Using the quadratic formula:

\[
b=\frac{-(2a-1)\pm\sqrt{\Delta}}{2}
\]

where the discriminant is:

\[
\Delta=(2a-1)^2-4(a^2-10^na)
\]

For a valid solution, the discriminant must be non-negative and its square root must produce an integer value of \(b\).

---

## 3. Implementation in Julia

The solution is implemented in Julia using a function that evaluates the quadratic equation and checks the validity of its solution.

### 3.1. Solving the Quadratic Equation

First, we define a function called `quadratic(n, a)`.

The function calculates the coefficients of the quadratic equation:

\[
p=2a-1
\]

\[
q=a^2-10^na
\]

The discriminant is then calculated as:

\[
\Delta=p^2-4q
\]

The corresponding Julia implementation is:

```julia
function quadratic(n,a)
    p  = 2a-1
    q  = a^2-(10^n)a
    Δ  = p^2-4q
    √Δ = sqrt(Δ)
    b  = (-p+√Δ)/2
```

### 3.2. Checking the Validity of the Solution

After calculating \(b\), we need to verify that it is an integer.

If the calculated value is not an integer, the function returns `nothing`, indicating that the candidate does not produce a valid solution.

```julia
    if b!=round(b)
        return nothing
    end
```

Next, we check whether \(b\) has at least \(n\) digits.

The smallest positive integer with \(n\) digits is:

\[
10^{n-1}
\]

Therefore, we apply the following condition:

```julia
    if Int(b) >= 10^(n-1)
        return (10^n)a + Int(b)
    end

end
```

If the conditions are satisfied, the function returns the concatenated number:

\[
a\times 10^n+b
\]

Otherwise, it returns `nothing`.

### 3.3. Searching for Valid Numbers

To find all valid 2025-numbers with up to 16 digits, we iterate over:

- \(n\) from 1 to 8.
- \(a\) from 1 to 99,999,999.

The upper limit of 8 for \(n\) corresponds to the maximum number of digits in the second part of a 16-digit number.

We use a comprehension to evaluate the function for the candidate values and retain only valid results.

```julia
@time begin
    results = [quadratic(n,a) for n in 1:8, a in 1:99999999 if quadratic(n,a) !== nothing]

    println("numbers: ",results)
    println("sum: ",sum(results))
    println(length(results))
end
```

The `@time` macro measures the execution time of the entire computation.

Finally, the program prints:

1. The identified 2025-numbers.
2. Their sum.
3. The number of identified results.

---

## 4. Final Result

After executing the program, the final result is:

\[
\boxed{T(16)=72673459417881349}
\]

<details>
<summary>Final Answer</summary>

**72673459417881349**

</details>

### Execution Time

The program successfully computes the result in approximately:

\[
\boxed{2.26\text{ seconds}}
\]

---

## 5. Development Tools

This project was developed using:

- **Julia:** The programming language used to implement the solution.
- **Pluto.jl:** Used for interactive experimentation and mathematical exploration.
- **Visual Studio Code:** Used for writing, editing, and organizing the Julia source code.

## 6. Additional Approaches

The repository also includes a directory containing alternative implementation attempts.

These approaches were based on different ideas and mathematical reasoning. However, their implementations were not sufficiently optimized, resulting in excessively long execution times.

They have been preserved to document the development process and the different approaches explored while solving the problem.

---

**Project Euler:** https://projecteuler.net/  
**Problem 932:** https://projecteuler.net/problem=932
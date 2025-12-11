def non_abundant_sums(limit=28123):

    abundant = []
    for n in range(12, limit + 1):  
        divisors_sum = 1  
        sqrt_n = int(n**0.5)
        
        for i in range(2, sqrt_n + 1):
            if n % i == 0:
                divisors_sum += i
                if i != n // i:  
                    divisors_sum += n // i
        
        if divisors_sum > n:
            abundant.append(n)
    
    can_be_sum = [False] * (limit + 1)
    
    for i in range(len(abundant)):
        a = abundant[i]
        for j in range(i, len(abundant)):
            s = a + abundant[j]
            if s > limit:
                break  
            can_be_sum[s] = True
    
    total = 0
    for n in range(1, limit + 1):
        if not can_be_sum[n]:
            total += n
    
    return total

def main():
    result = non_abundant_sums()
    print(f"Сумма всех чисел до 28123, которые нельзя представить как сумму двух избыточных чисел: {result}")

if __name__ == "__main__":
    main()
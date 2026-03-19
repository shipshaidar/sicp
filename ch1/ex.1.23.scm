#lang sicp

; (runtime) возвещает время (например, в миллисекундах).
; P. S. Это например смущает.


(define (timed-prime-test n)
  (newline)
  (display n)
  (start-prime-test n (runtime)))

(define (start-prime-test n start-time)
  (if (prime? n)
      (report-prime (- (runtime) start-time))))

(define (report-prime elapsed-time)
  (display " *** ")
  (display elapsed-time))

(define (smalles-devisor n)
  (find-divisor n 2))

(define (find-divisor n test-divisor)
  (cond ((> (square test-divisor) n) n)
        ((divides? test-divisor n) test-divisor)
        (else (find-divisor n (next test-divisor)))))

(define (divides? a b)
  (= (remainder b a) 0))

(define (square x) (* x x))

(define (prime? n)
  (= n (smalles-devisor n)))

(define (search-for-primes low high)
  (timed-prime-test low)
  (if (>= low high)
      'done
      (search-for-primes (+ low 1) high)))

(define (next x)
  (if (= x 2)
      3
      (+ x 2)))

(search-for-primes 1000 1021)
(newline)
(search-for-primes 10000 10037)
(newline)
(search-for-primes 1000000 1000037)
(newline)

; Алгоритм увеличился в 2 раза, потому что проверять надо в 2 раза меньше чисел,
; чем было в 1.22.
#lang sicp

(define (filtered-accumulate-rec combiner null-value term a next b predicate?)
  (if (> a b)
      null-value
      (if (predicate? a)
          (combiner (term a)
                    (filtered-accumulate-rec combiner null-value
                                             term (next a) next b predicate?))
          (filtered-accumulate-rec combiner null-value term (next a)
                                   next b predicate?))))

(define (filtered-accumulate-iter combiner null-value term a next b predicate?)
  (define (iter c acc)
    (if (> c b)
        acc
        (if (predicate? c)
            (iter (next c) (combiner acc (term c)))
            (iter (next c) acc))))
  (iter a null-value))

(define (sum-even-test a b)
  (filtered-accumulate-iter + 0 identity a inc b even?))


(define (smalles-devisor n)
  (find-divisor n 2))

(define (find-divisor n test-divisor)
  (cond ((> (square test-divisor) n) n)
        ((divides? test-divisor n) test-divisor)
        (else (find-divisor n (+ test-divisor 1)))))

(define (divides? a b)
  (= (remainder b a) 0))

(define (square x) (* x x))

(define (prime? n) ; (prime? 1) => #t, что ошибка...
  (= n (smalles-devisor n)))

(define (sum-squared-prime a b)
  (- (filtered-accumulate-iter + 0 identity a inc b prime?) 1))

(define (product-mutually-prime n)
  (define (mutually-prime? i)
    (= (gcd i n) 1))
  (filtered-accumulate-iter * 1 identity 1 inc (- n 1) mutually-prime?))

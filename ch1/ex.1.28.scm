#lang sicp

(define (smalles-devisor n)
  (find-divisor n 2))

(define (find-divisor n test-divisor)
  (cond ((> (square test-divisor) n) n)
        ((divides? test-divisor n) test-divisor)
        (else (find-divisor n (+ test-divisor 1)))))

(define (divides? a b)
  (= (remainder b a) 0))

(define (prime? n)
  (= n (smalles-devisor n)))


(define (expmod base exp m)
  (cond ((= exp 0) 1)
        ((even? exp)
         (non-trivial-square-root (expmod base (/ exp 2) m) m))
        (else
         (remainder (* base (expmod base (- exp 1) m))
                    m))))

(define (non-trivial-square-root x m)
  (if (and (= (remainder (square x) m) 1)
           (not (= x 1))
           (not (= x (- m 1))))
      0
      (remainder (square x) m))) ; (expmod) в этом случае работает как в 1.25.
      

(define (square x) (* x x))

(define (miller-rabin-test n)
  (define (try-it a)
    (= (expmod a (- n 1) n) 1)) ; Надо вичслить a^{n-1} и сравнить с 1.
  (try-it (+ 1 (random (- n 1)))))

(miller-rabin-test 561)
(prime? 561)
(miller-rabin-test 1105)
(prime? 1105)
(miller-rabin-test 1729)
(prime? 1729)
(miller-rabin-test 2465)
(prime? 2465)
(miller-rabin-test 2821)
(prime? 2821)
(miller-rabin-test 6601)
(prime? 6601)


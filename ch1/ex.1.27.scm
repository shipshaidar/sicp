#lang sicp

; Скопируем код из задачи 1.22.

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

; Скопируем код из задачи 1.25.
(define (expmod base exp m)
  (cond ((= exp 0) 1)
        ((even? exp)
         (remainder (square (expmod base (/ exp 2) m))
                    m))
        (else
         (remainder (* base (expmod base (- exp 1) m))
                    m))))

(define (square x) (* x x))

; Поменяем fermat-test.
(define (carmichael-test n)
  (define (try-it a)
    (= (expmod a n n) a))
  (try-it (+ 1 (random (- n 1)))))

(carmichael-test 561)
(prime? 561)
(carmichael-test 1105)
(prime? 1105)
(carmichael-test 1729)
(prime? 1729)
(carmichael-test 2465)
(prime? 2465)
(carmichael-test 2821)
(prime? 2821)
(carmichael-test 6601)
(prime? 6601)


#lang sicp

(define (new-if predicate then-clause else-clause)
  (cond (predicate then-clause)
        (else else-clause)))

(define (sqrt-iter guess x)
  (if (good-enough? guess x)
      guess
      (sqrt-iter (improve guess x)
                 x)))

(define (improve guess x)
  (average guess (/ x guess)))

(define (average x y)
  (/ (+ x y) 2))

(define (good-enough? guess x)
  (< (abs (- (square guess) x)) 0.001))

(define (square x) (* x x))

(define (sqrt x)
  (sqrt-iter 1.0 x))

(define (sqrt-iter-new-if guess x)
  (new-if (good-enough? guess x)
          guess
          (sqrt-iter-new-if (improve guess x) x)))

(define (sqrt-new-if x)
  (sqrt-iter-new-if 1.0 x))

(sqrt 0.002)
(sqrt 4)

; Бесконечная рекурсия. Каждый аргумент нового-если будет вычисляться при
; подстановке. В данном случае бесконечный рекурсивный вызов происходит, когда
; вычисляют третий аргумент.
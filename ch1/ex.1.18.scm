#lang sicp

; Смотри решение 1.17.

(define (fast* a b)
  (define (iter x y s)
    (cond ((= y 0) s)
          ((even? y) (iter (double x) (halve y) s))
          (else (iter x (- y 1) (+ s x)))))
  (iter a b 0))

(define (double x)
  (+ x x))

(define (halve x)
  (/ x 2))

(define (even? x)
  (= (remainder x 2) 0))


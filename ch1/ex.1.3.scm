#lang sicp

(define (min-of-two x y)
  (if (>= x y) y x))

(define (min-of-three x y z)
  (min-of-two x (min-of-two y z)))

(define (square x) (* x x))

(define (sum-of-squares x y)
  (+ (square x) (square y)))

(define (f x y z)
  (cond ((= x (min-of-three x y z)) (sum-of-squares y z))
        ((= y (min-of-three x y z)) (sum-of-squares x z))
        (else (sum-of-squares x y))))
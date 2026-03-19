#lang sicp

(define (compose f g)
  (lambda (x) (f (g x))))

(define (repeated f n)
  (define (iter fn i acc)
    (if (= i n)
        acc
        (iter fn (+ i 1) (compose f acc))))
  (iter f 1 f))

(define (square x) (* x x))
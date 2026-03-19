#lang sicp


(define (compose f g)
  (lambda (x) (f (g x))))

(define (repeated f n)
  (define (iter fn i acc)
    (if (= i n)
        acc
        (iter fn (+ i 1) (compose f acc))))
  (iter f 1 f))

(define (smooth f)
  (define dx 0.00001)
  (lambda (x)
    (/ (+ (f (- x dx))
          (f x)
          (f (+ x dx)))
       3)))

(define (smooth-repeated f n)
    (repeated smooth n) f)
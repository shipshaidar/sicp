#lang sicp

(define tolerance 0.00001)

(define (fixed-point f first-guess)
  (define (close-enough? v1 v2)
    (< (abs (- v1 v2)) tolerance))
  (define (try guess)
    (display guess)
    (newline)
    (let ((next (f guess)))
      (if (close-enough? guess next)
          next
          (try next))))
  (try first-guess))


(define (average x y)
  (/ (+ x y) 2))

(define (x^x x)
  (fixed-point (lambda (y) (/ (log 1000)
                              (log y)))
               2.0))

(define (x^x-average x)
  (fixed-point (lambda (y) (average y (/ (log 1000)
                                         (log y))))
               2.0))
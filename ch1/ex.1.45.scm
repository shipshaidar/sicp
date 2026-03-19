#lang sicp

(define (compose f g)
  (lambda (x) (f (g x))))

(define (repeated f n)
  (define (iter fn i acc)
    (if (= i n)
        acc
        (iter fn (+ i 1) (compose f acc))))
  (iter f 1 f))

(define (average-damp f)
  (lambda (x) (average x (f x))))

(define (average x y)
  (/ (+ x y) 2))

(define (fixed-point f guess)
  (define tolerance 0.0001)
  (define (close-enough? v1 v2)
    (< (abs (- v1 v2)) tolerance))
  (define (try guess)
    (let ((new-guess (f guess)))
      (if (close-enough? guess new-guess)
          new-guess
          (try new-guess))))
  (try guess))

; Усредняем столько раз, сколько указывает степень.
(define (n-root x n)
  (fixed-point ((repeated average-damp n) (lambda (y) (/ x (expt y (- n 1)))))
               1.0))

(n-root 2 2) ; sqrt(2)
(n-root 2 3) ; cbrt(2)
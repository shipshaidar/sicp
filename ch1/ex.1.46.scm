#lang sicp

(define (iterative-improve close-enough? improve)
  (lambda (init-guess)
    (define (iter guess)
      (if (close-enough? guess)
          guess
          (iter (improve guess))))
    (iter init-guess)))

(define (sqrt x)
  ((iterative-improve (lambda (guess) (< (abs (- (* guess guess) x)) 0.001))
                      (lambda (guess) (/ (+ guess (/ x guess)) 2)))
   1.0))

(define (fixed-point f)
  ((iterative-improve (lambda (guess) (< (abs (- guess (f guess))) 0.0001))
                      (lambda (guess) (f guess)))
   1.0))

(sqrt 2)
(fixed-point cos)
#lang sicp

(define (cont-frac-iter n d k)
  (define (iter i acc)
    (if (= i 0)
        acc
        (iter (- i 1) (/ (n i) (+ (d i) acc)))))
  (iter k 0))

(define (tan-cf x k)
  (cont-frac-iter (lambda (i) (if (= i 1) x (- (square x))))
                  (lambda (i) (- (* 2 i) 1))
                  k))

(define (square x) (* x x))

(tan-cf (/ 3.1415926 4) 10.0)
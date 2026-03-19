#lang sicp

(define (fast-expt b n)
  (define (iter a p s)
    (cond ((= p 0) s)
          ((even? p) (iter (square a) (/ p 2) s))
          (else (iter a (- p 1) (* s a)))))
  (iter b n 1))

(define (even? x)
  (= (remainder x 2) 0))

(define (square x) (* x x))
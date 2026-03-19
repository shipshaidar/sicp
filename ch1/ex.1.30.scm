#lang sicp

(define (sum term a next b)
  (define (iter a result)
    (if (> a b)
        result
        (iter (next a) (+ result (term a)))))
  (iter a 0))

(define (identity x) x)
(define (inc x) (+ x 1))

(define (test)
  (and (= (sum identity 1 inc 10) 55)
       (= (sum identity 1 inc 100) 5050)))
#lang sicp

(define (accumulate-rec combiner null-value term a next b)
  (if (> a b)
      null-value
      (combiner (term a)
                (accumulate-rec combiner null-value term (next a) next b))))

(define (accumulate-iter combiner null-value term a next b)
  (define (iter c acc)
    (if (> c b)
        acc
        (iter (next c) (combiner (term c) acc))))
  (iter a null-value))

(define (sum a b)
  (accumulate-rec + 0 identity a inc b))

(define (product a b)
  (accumulate-rec * 1 identity a inc b))
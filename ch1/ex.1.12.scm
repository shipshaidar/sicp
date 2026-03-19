#lang sicp

; Посмотрите формулу треугольника Паскаля.

(define (pascals-triangle k n) ; элемент k в строке n.
  (if (or (= k 0) (= n 0))
      1
      (+ (pascals-triangle k (- n 1))
         (pascals-triangle (- k 1) (- n 1)))))
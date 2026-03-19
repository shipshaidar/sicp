#lang sicp

(define (product-iter term a next b)
  (define (iter c result)
    (if (> c b)
        result
        (iter (next c) (* result (term c)))))
  (iter a 1))

(define (product-rec term a next b)
  (if (> a b)
      1
      (* (term a)
         (product-rec term (next a) next b))))

(define (factorial n)
  (product-iter identity 1 inc n))

(define (fact-rec n)
  (product-rec identity 1 inc n))

; Чтобы решить задачу о pi/4, посмотрим разложение формулы Валлиса.
; Дроби перемножаются. В числителях будут чётные, а знаменателях стоят
; нечётные числа. Аргументом wallis-term будет номер дроби в разложении.
; Отсчёт начинается с 2, чтобы получить pi/4. Если отсчитывать с 1,
; получим pi/2.

(define (pi/4 n)
  (product-iter wallis-term 2 inc n))

(define (wallis-term n)
  (if (even? n)
      (/ n (+ n 1))
      (/ (+ n 1) n)))

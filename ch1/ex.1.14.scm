#lang sicp


(define (count-change amount)
  (cc amount 5))

(define (cc amount kinds-of-coins)
  (display 1) ; Нужны для
  (display " ") ; подсчёта числа операций.
  (cond ((= amount 0) 1)
        ((or (< amount 0) (= kinds-of-coins 0)) 0)
        (else (+ (cc amount
                     (- kinds-of-coins 1))
                 (cc (- amount
                        (first-denomination kinds-of-coins))
                     kinds-of-coins)))))

(define (first-denomination kinds-of-coins)
  (cond ((= kinds-of-coins 1) 1)
        ((= kinds-of-coins 2) 5)
        ((= kinds-of-coins 3) 10)
        ((= kinds-of-coins 4) 25)
        ((= kinds-of-coins 5) 50)))
; ___________________________________________
; Дерево нарисовать не могу, но вот сложность:
; (count-change 1) => 11 операций (вызовов)
; (count-change 2) => 13 операций
; (count-change 3) => 15 операций
; (count-change 4) => 17
; (count-change 5) => 19
; (count-change 6) => 25
; (count-change 7) => 29
; (count-change 8) => 33
; (count-change 9) => 39
; (count-change 10) => 41
; (count-change 11) => 55
; (count-change 50) => 1571
; (count-change 100) => 15499
; Какая функция так себя ведёт? Полином. Например, f(n) = 0.5n^2 + 2n + 10
;                                                  f(n) = 1.5n^2 + 2n + 300
; Таким образом, Theta(n^2).
#lang sicp

(define (expmod base exp m)
  (cond ((= exp 0) 1)
        ((even? exp)
         (remainder (* (expmod base (/ exp 2) m)
                       (expmod base (/ exp 2) m))
                    m))
        (else
         (remainder (* base (expmod base (- exp 1) m))
                    m))))

; Проблема данного кода в том, что кусок (expmod base (/ exp 2) m)
; вычисляется дважды. В Scheme работает аппликативный порядок действий,
; поэтому умножение будет медленнее, чем (square (expmod base (/ exp 2) m)).
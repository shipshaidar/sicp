#lang sicp

; Математическая задача.
; Посмотрите свойства золотого сечения, а именно:
; phi^2 = phi + 1, psi^2 = psi + 1.
; _______________________________________________
; Надо доказать, что Fib(n) = (psi^n - phi^n)/sqrt(5)
; с помощью индукции. Это значит, что надо показать,
; что Fib(n+1) = (psi^{n+1} - phi^{n+1)/sqrt(5).

; Fib(n+1) = Fib(n) + Fib(n-1),
; Fib(n+1) = (psi^n - phi^n)/sqrt(5) + (psi^{n-1} - phi^{n-1})/sqrt(5),
; Fib(n+1) = ((psi^n - phi^n) + (psi^{n-1} - phi^{n-1}))/sqrt(5).
; Разберём числитель (psi^n - phi^n) + (psi^{n-1} - phi^{n-1}) отдельно:
; psi^n - phi^n + psi^{n-1} - phi^{n-1},
; psi^n + psi^{n-1} - phi^n - phi^{n-1},
; psi^n (1 + 1/psi) - phi^n (1 + 1/ phi).
; Так как 1 + 1/psi = 1/psi (psi + 1),
;         1 + 1/phi = 1/phi (phi + 1), мы получим
; psi^n 1/psi (psi + 1) - phi^n 1/phi (phi + 1),
; psi^{n-1} (psi + 1) - phi^{n-1} (phi + 1).
; Так как phi^2 = phi + 1, psi^2 = psi + 1, то
; psi^{n-1} phi^2 - phi^{n-1} phi^2,
; psi^{n+1} - phi^{n+1}.
; В числителе psi^{n+1} - phi^{n+1}.
; Таким образом, Fib(n+1) = (psi^{n+1} - phi^{n+1})/sqrt(5).
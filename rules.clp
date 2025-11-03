; ---------------------------------
; Archivo: reglas.clp
; Define la lógica del problema.
; ---------------------------------

;; --- REGLAS DE MOVIMIENTO ---

; Regla 1: Caminar
; Proposito: Si el mono está en el suelo y no está donde está la caja,
;            camina hacia la caja.
(defrule caminar-hacia-caja
   ?estado <- (estado (mono-en ?pos-mono)
                     (mono-sobre suelo)
                     (caja-en ?pos-caja&:(neq ?pos-mono ?pos-caja)))
   =>
   (modify ?estado (mono-en ?pos-caja))
   (printout t "El mono camina de " ?pos-mono " a " ?pos-caja crlf)
)

; Regla 2: Empujar la caja
; Proposito: Si el mono está en el suelo, en la misma posición que la caja,
;            y la caja no está en el centro (donde está la banana),
;            empuja la caja al centro.
(defrule empujar-caja-al-centro
   ?estado <- (estado (mono-en ?pos)
                     (mono-sobre suelo)
                     (caja-en ?pos&:(neq ?pos centro)))
   =>
   (modify ?estado (mono-en centro) (caja-en centro))
   (printout t "El mono empuja la caja de " ?pos " al centro" crlf)
)

; Regla 3: Subirse a la caja
; Proposito: Si el mono está en el suelo y en la misma posición que la caja,
;            se sube a la caja.
(defrule subirse-caja
   ?estado <- (estado (mono-en ?pos)
                     (mono-sobre suelo)
                     (caja-en ?pos))
   =>
   (modify ?estado (mono-sobre caja))
   (printout t "El mono se sube a la caja en " ?pos crlf)
)

; Regla 4: Bajarse de la caja
; Proposito: Si el mono está sobre la caja pero no puede agarrar la banana
;            (porque no está en el centro), se baja.
(defrule bajarse-caja
   ?estado <- (estado (mono-en ?pos&:(neq ?pos centro))
                     (mono-sobre caja))
   =>
   (modify ?estado (mono-sobre suelo))
   (printout t "El mono se baja de la caja (no está en el lugar correcto)" crlf)
)


;; --- REGLAS DE OBJETIVO ---

; Regla 5: Agarrar la banana
; Proposito: Si el mono está en el centro, sobre la caja,
;            y aún no tiene la banana, la agarra.
(defrule agarrar-banana
   ?estado <- (estado (mono-en centro)
                     (mono-sobre caja)
                     (tiene-banana no))
   =>
   (modify ?estado (tiene-banana si))
   (printout t "¡EL MONO AGARRA LA BANANA!" crlf)
)

; Regla 6: Objetivo cumplido
; Proposito: Si el objetivo es "conseguir banana" y el estado
;            muestra que "tiene-banana si", el problema está resuelto.
(defrule objetivo-cumplido
   ?objetivo <- (objetivo (conseguir banana))
   (estado (tiene-banana si))
   =>
   (printout t "--- ¡PROBLEMA RESUELTO! ---" crlf)
   (retract ?objetivo) ; <--- Esta es la función correcta
   (halt))

(deftemplate estado
   (slot mono-en (type SYMBOL))     ; Posición horizontal del mono (puerta, centro, ventana)
   (slot mono-sobre (type SYMBOL))   ; Posición vertical del mono (suelo, caja)
   (slot caja-en (type SYMBOL))     ; Posición de la caja (puerta, centro, ventana)
   (slot tiene-banana (type SYMBOL) (default no)) ; Si el mono tiene la banana
)

(deftemplate objetivo
   (slot conseguir (type SYMBOL)) ; El objetivo final (ej: banana)
)
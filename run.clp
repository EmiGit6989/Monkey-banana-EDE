; Cargar las definiciones
(load "monkey_and_banana/templates.clp")
(load "monkey_and_banana/facts.clp")
(load "monkey_and_banana/rules.clp")

; Limpiar el entorno y cargar los hechos iniciales
(reset)

; Ejecutar las reglas
(run)
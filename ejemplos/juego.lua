-- =====================================================================
-- 🎮 JUEGO · Parque de pruebas
-- Lleva la cuenta de las monedas y la dibuja en pantalla. Va en la «Meta».
-- La tabla global `juego` la comparten todos los scripts (ver moneda.lua).
-- =====================================================================

_G.juego = { monedas = 0, total = 8, ganado = false }

function al_iniciar()
    juego.monedas = 0
    juego.ganado = false
    mensaje("Recoge las 8 monedas doradas. WASD para moverte, Espacio para saltar")
end

function al_actualizar(dt)
    -- Un panel arriba a la izquierda con la cuenta
    rectangulo(0.015, 0.02, 0.22, 0.07, "#00000088")
    texto(0.03, 0.035, "Monedas: " .. juego.monedas .. " / " .. juego.total, 26, "amarillo")

    if juego.monedas >= juego.total and not juego.ganado then
        juego.ganado = true
        mensaje("¡Lo lograste! Ahora prueba a cambiar algo en el editor")
    end
    if juego.ganado then
        texto_centrado(0.5, 0.42, "¡Lo lograste!", 54, "amarillo")
    end
end

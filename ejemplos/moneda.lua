-- =====================================================================
-- 🪙 MONEDA · al pasar por encima se recoge
-- La moneda tiene una ⚡ Zona: cuando el jugador entra, el motor llama a al_entrar.
-- =====================================================================

function al_entrar(quien)
    juego.monedas = juego.monedas + 1
    self:borrar()
end

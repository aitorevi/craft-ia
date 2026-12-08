# 0013. Gemini en pausa hasta tener licencias de Gemini Code Assist

- **Estado:** Aceptada
- **Fecha:** 2026-12-08

## Contexto

La decisión 0012 incluyó Gemini (Gemini CLI y Gemini Code Assist en VS Code y en JetBrains) entre las herramientas objetivo, porque la empresa usa Gemini internamente.

Al intentar probarlo:

- Con una cuenta de empresa, Gemini CLI pide el proyecto de Google Cloud donde están las licencias (`GOOGLE_CLOUD_PROJECT`).
- Con el proyecto indicado, pide además una licencia de Gemini Code Assist asignada al usuario, y no la tenemos.
- No hay alternativa gratuita: desde el 18 de junio de 2026, Gemini CLI y las extensiones de IDE dejaron de atender el plan gratuito para particulares, y la clave de API es de pago por uso.

## Decisión

Paralizar las pruebas con Gemini. Sus tres combinaciones quedan como ⏸️ (bloqueado) en `pilot/results.md`. La prueba sigue con el resto de herramientas.

## Por qué

- Sin licencia no se puede probar.
- No tiene sentido pagar aparte solo para la prueba.
- Si no hay licencias de Gemini Code Assist, nadie en la empresa puede usar Gemini en el IDE ni en la terminal. Gemini no debe bloquear el kit para las herramientas que sí se usan.

## Consecuencias

- El kit mantiene los formatos estándar y el ajuste de Gemini descrito en `adapters/README.md`, pero sin verificar.
- Los pasos de configuración que hemos descubierto (proyecto y licencia) quedan en el hallazgo 12 de `pilot/results.md`, para la guía de instalación.
- Se retoma cuando la empresa confirme que hay licencias de Gemini Code Assist y asigne una para la prueba.

## Alternativas descartadas

- **Probar con una cuenta personal:** ya no hay plan gratuito para particulares.
- **Usar una clave de API de pago:** un coste añadido solo para la prueba.

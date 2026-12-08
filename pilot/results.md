# Resultados de la prueba

Qué está probado y qué no. El plan y los checks están en [`README.md`](README.md).

**Leyenda:** ⬜ sin probar · ✅ funciona · ⚠️ funciona a medias · ❌ no funciona · ⏸️ bloqueado (no se puede probar todavía) · ➖ no aplica

## Fase 1: skills dentro del proyecto

| # | Combinación | C1 Lee AGENTS.md | C2 Ve la skill | C3 Usa la skill sola | C4 Aplica las normas | C5 Usa la skill si se le pide |
|---|---|---|---|---|---|---|
| 1 | Copilot · JetBrains | ✅ | ✅ | ✅ | ✅ | ✅ |
| 2 | Copilot · VS Code | ✅ | ✅ | ✅ | ✅ | ✅ |
| 3 | Copilot CLI | ✅ | ✅ | ✅ | ✅ | ✅ |
| 4 | Claude Code | ✅ | ✅ | ✅ | ✅ | ✅ |
| 5 | Gemini CLI | ⏸️ | ⏸️ | ⏸️ | ⏸️ | ⏸️ |
| 6 | Gemini Code Assist · VS Code | ⏸️ | ⏸️ | ⏸️ | ⏸️ | ⏸️ |
| 7 | Gemini Code Assist · JetBrains | ⏸️ | ⏸️ | ⏸️ | ⏸️ | ⏸️ |

## Fase 1b: sin la línea fija en AGENTS.md (opcional)

| # | Combinación | C3 Usa la skill sola |
|---|---|---|
| 1 | Copilot · JetBrains | ⬜ |
| 2 | Copilot · VS Code | ⬜ |
| 3 | Copilot CLI | ⬜ |
| 4 | Claude Code | ⬜ |
| 5 | Gemini CLI | ⏸️ |
| 6 | Gemini Code Assist · VS Code | ⏸️ |
| 7 | Gemini Code Assist · JetBrains | ⏸️ |

## Fase 2: plugin activado por proyecto (decisión 0014)

| # | Combinación | C2 Ve la skill | C3 Usa la skill sola | C5 Usa la skill si se le pide | C6 No aparece fuera del proyecto |
|---|---|---|---|---|---|
| 1 | Copilot · JetBrains | ✅ | ✅ | ✅ | ❌ |
| 2 | Copilot · VS Code | ✅ | ✅ | ✅ | ✅ |
| 3 | Copilot CLI | ✅ | ✅ | ✅ | ✅ |
| 4 | Claude Code | ✅ | ✅ | ✅ | ✅ |
| 5 | Gemini CLI | ⏸️ | ⏸️ | ⏸️ | ⏸️ |
| 6 | Gemini Code Assist · VS Code | ⏸️ | ⏸️ | ⏸️ | ⏸️ |
| 7 | Gemini Code Assist · JetBrains | ⏸️ | ⏸️ | ⏸️ | ⏸️ |

## Fase 2b: skills solo en `.agents/skills/`

Prueba corta para decidir cómo llega el kit a Copilot (hallazgo 16). En Claude Code, el resultado bueno es que **no** vea la skill.

| # | Combinación | C2 Ve la skill | C5 Usa la skill si se le pide |
|---|---|---|---|
| 1 | Copilot · JetBrains | ✅ | ✅ |
| 2 | Copilot · VS Code | ✅ | ➖ |
| 3 | Copilot CLI | ✅ | ➖ |
| 4 | Claude Code (bien = no la ve) | ✅ | ➖ |

## Hallazgos

Lo que vamos aprendiendo y que afecta a las decisiones del kit.

1. **Leer el `AGENTS.md` depende de la herramienta, no del modelo.** En Copilot para Rider, el C1 funciona igual con cinco modelos distintos.
2. **La skill está en dos carpetas, pero aparece una sola vez.** Ni Copilot (Rider, VS Code y CLI) ni Claude Code la duplican.
3. **Copilot en Rider y Claude Code también listan las skills personales del usuario**: las de su cuenta de claude.ai, que Claude Code sincroniza ("claude.ai sync"). Copilot en VS Code y Copilot CLI no las listaron. Dos consecuencias:
   - Muestra que lo instalado a nivel de usuario llega a todos los proyectos. Por eso se descartó instalar el kit en la carpeta del usuario (decisión 0014).
   - Las skills personales pueden competir con la del kit. En C3 hay que fijarse en qué skill usa la IA. En Rider, con una skill personal de tests instalada, eligió la del kit (`testing`).
4. **Sin pedírselo, la IA abre la skill y sigue su flujo completo** (Copilot en VS Code). Crea los tests donde indica la skill, pone el comentario de control, nombra los tests por comportamiento y condición, separa preparar/actuar/comprobar y ejecuta `npm test` antes de terminar.
5. **Los fallos intermedios de las herramientas no afectan al resultado.** En VS Code y en Rider intentó crear el fichero de test antes que la carpeta `test/`, falló y lo corrigió sola.
6. **A veces hace más de lo que se le pide.** En C5 se le pidió un test para importes negativos: en VS Code creó cinco, y en Rider, Copilot CLI y Claude Code, con el mismo modelo, uno solo. No depende del IDE: el mismo modelo no siempre hace lo mismo. La skill no lo impide (la norma DESIGN-04 sí, pero no está en la skill).
7. **Cambió el valor esperado de un test para que coincidiera con el código, sin preguntar.** En C5 escribió un test que esperaba 85.5 (descuentos encadenados), falló porque el código da 85 (descuentos sumados), y cambió el test a 85 con una explicación equivocada ("por el redondeo"). Aquí acertó, porque el test estaba mal, pero la regla de negocio era ambigua ("un 5% extra" puede ser sumado o encadenado) y debería haber preguntado (AI-04). Si el error hubiera estado en el código, lo habría dejado fijado en el test. Es el riesgo de que los tests copien el código en lugar de la regla de negocio. En Rider no llegó a pasar, porque ningún test falló.
8. **Mismo modelo y misma skill dan casi el mismo resultado en IDEs distintos.** En C3, Copilot con Claude Opus 5.5 generó en Rider y en VS Code prácticamente los mismos 8 tests: mismos casos, mismos nombres salvo matices, misma estructura y el mismo test sin condición en el nombre ("rounds… to two decimals"). Es la señal de consistencia que buscamos con el kit. Copilot CLI generó también los mismos 8 casos, y Claude Code, con el mismo modelo, los mismos más uno (separa "100 o más" de "exactamente 100").
9. **La línea fija del `AGENTS.md` hace que la IA abra la skill.** En C3, Copilot CLI empezó diciendo "Primero cargo la skill de testing, como exige AGENTS.md". Confirma la decisión 0010: la línea que dice cuándo usar la skill funciona.
10. **Los plugins personales también actúan en cada conversación.** En Claude Code, un plugin de memoria instalado por el usuario se ejecutó antes de responder al C2. No solo las skills personales pueden influir: también los plugins y sus automatismos. Hay que tenerlo en cuenta al hablar de lo que hay instalado a nivel de usuario. Además, un plugin de memoria recuerda entre conversaciones: en la fase 2, tras un reset y un `/clear`, la IA comentó que "las pruebas de una sesión anterior no se guardaron". Una conversación nueva no parte de cero si hay memoria personal activa.
11. **Una skill apenas ocupa contexto mientras no se usa.** En Claude Code, `/skills` muestra que `testing` cuesta unos 30 tokens: solo su nombre y su descripción. El cuerpo solo se carga cuando la IA la abre. Apoya agrupar las normas en skills (decisión 0010).
12. **Gemini con cuenta de empresa necesita el proyecto de Google Cloud.** El inicio de sesión funciona, pero Gemini CLI no arranca hasta indicarle el ID del proyecto donde la empresa tiene las licencias (variable `GOOGLE_CLOUD_PROJECT`, por ejemplo en `~/.gemini/.env`). La guía de instalación del kit tiene que explicar este paso y de dónde sacar el ID. Además, el usuario necesita una **licencia de Gemini Code Assist asignada** en ese proyecto: con el proyecto indicado pero sin licencia, el error es "You do not have a valid license of this product". Que la empresa use Gemini en otros productos no implica tener esa licencia. Tampoco sirve una cuenta personal como alternativa: desde el 18 de junio de 2026, Gemini CLI y las extensiones de IDE dejaron de atender el plan gratuito para particulares. Sin licencia de empresa, la única vía es una clave de API de pago por uso.
13. **En Claude Code, el plugin activado por proyecto se instala solo al confiar en la carpeta.** En la fase 2 solo preguntó si se confiaba en la carpeta, y la skill del plugin apareció sin ejecutar `claude plugin install`, aunque la documentación dice que cada persona tiene que instalarlo una vez. Puede deberse a que el marketplace es un repo público. Conviene confirmarlo con otra persona o en otra máquina.
14. **En Claude Code, el plugin activado por proyecto no sale de su proyecto.** En una carpeta sin el kit, `/skills` muestra las mismas skills que antes salvo la del plugin (15 en lugar de 16). Confirma la decisión 0014 en Claude Code: el kit solo actúa en los repos que lo activan.
15. **Copilot CLI no instala solo el plugin que activa el repo.** Con `.github/copilot/settings.json` en el proyecto, solo preguntó si se confiaba en la carpeta; ni `/skills` ni `/plugin` muestran el plugin, ni después de reiniciar. Coincide con lo que dicen los mantenedores de Copilot CLI: `enabledPlugins` en ese fichero no instala plugins automáticamente. Hay que instalarlo una vez, y comprobar después que no se activa en otros proyectos (C6). El fichero sí sirve para registrar el marketplace: `craft-ia` aparece en `/plugin` sin añadirlo a mano, y desde ahí se instala el plugin. **Una vez instalado, solo se activa en los proyectos que lo declaran:** en una carpeta sin el kit no aparece (C6), aunque `/plugin` lo marque como "User". Ese "User" indica dónde está instalado, no dónde está activo. En `/plugin` se ve en la lista de instalados desde cualquier carpeta, pero solo está activado (✓, "1/3 enabled") en el proyecto que lo declara; fuera aparece desactivado (•, "0/3 enabled"). Según la referencia de la CLI, Copilot también lee `.claude/settings.json`: por comprobar si bastaría con un solo fichero de ajustes para las dos herramientas.
16. **Copilot en Rider activa el plugin en todos los proyectos.** El plugin se instala una vez y lo comparten Copilot CLI, VS Code y Rider. La CLI y VS Code solo lo activan en los repos que lo declaran, pero Rider (plugin de Copilot 1.13.1-251) lo usa también en una carpeta sin el kit (C6). Es justo lo que la decisión 0014 quería evitar: en Rider, el kit influiría en todos los proyectos, incluidos los de otros colaboradores y lenguajes. Mientras siga así, en un ordenador donde se use Rider, instalar el plugin de Copilot hace que se active en todos los proyectos. **Confirmado también con Rider actualizado** (Rider 2026.3.1, plugin de Copilot 1.22.0-261): en la carpeta sin el kit, la IA carga la skill desde `~/.copilot/installed-plugins/` y cita su código de control. La versión nueva sí distingue en el proyecto que la skill viene "del plugin del proyecto", pero fuera de él la sigue cargando. La instalación guarda el plugin como desactivado a nivel de usuario (`"enabled": false`), y aun así Rider lo carga. Tampoco sirve desactivarlo además en `~/.copilot/settings.json` (`"enabledPlugins": {"craft-ia-pilot@craft-ia": false}`): Rider lo sigue cargando en todas partes. **Rider carga todo lo que está instalado, sin mirar si está activado.** Reportado a GitHub el 2026-12-08: [microsoft/copilot-intellij-feedback#2257](https://github.com/microsoft/copilot-intellij-feedback/issues/2257). El aviso usa el plugin de prueba de este repo para reproducir el fallo.
17. **Copilot lee las skills de `.agents/skills/` sin necesitar `.claude/skills/`, y Claude Code no las ve.** En la fase 2b, con la skill solo en `.agents/skills/` y el plugin de prueba desinstalado:
   - Copilot en Rider la lista y, al pedírsela, la abre y cita su código de control (`CRAFT-IA-SKILL-OK-3M8`). Junto a ella sigue listando las skills personales (hallazgo 3).
   - Copilot en VS Code y Copilot CLI también la listan. La CLI la marca como skill "del proyecto".
   - Claude Code no la lista. Además, avisa por su cuenta de que el `AGENTS.md` pide usar la skill `testing` y no la tiene. Si un día no le llega el plugin, la IA lo dice en lugar de seguir como si nada.
   
   Por tanto, si las copias del repo van solo en `.agents/skills/`, Copilot las usa y Claude Code no las duplica con las de su plugin.

## Mejoras pendientes para la skill

Se aplicarán al terminar la fase 1 en todas las herramientas, para no cambiar la prueba a mitad.

- Hacer solo lo que se pide: si piden un test, añadir ese test (hallazgo 6).
- Cuando un test nuevo falla, decidir si está mal el test o el código comparándolo con la regla de negocio, no con el código. Si la regla no está clara, preguntar antes de cambiar nada (hallazgo 7).

## Registro

Una línea por check ejecutado. La versión y el modelo importan: el mismo check puede dar resultados distintos con otra versión.

| Fecha | # | Check | Resultado | Versión de la herramienta | Modelo | Notas |
|---|---|---|---|---|---|---|
| 2026-12-08 | 1 | C1 | ✅ | Plugin de Copilot 1.13.1-251 | Auto | Copilot en Rider. Con "Auto", Copilot elige el modelo en cada conversación |
| 2026-12-08 | 1 | C1 | ✅ | Plugin de Copilot 1.13.1-251 | Grok | Copilot en Rider |
| 2026-12-08 | 1 | C1 | ✅ | Plugin de Copilot 1.13.1-251 | Gemini | Copilot en Rider |
| 2026-12-08 | 1 | C1 | ✅ | Plugin de Copilot 1.13.1-251 | GPT | Copilot en Rider |
| 2026-12-08 | 1 | C1 | ✅ | Plugin de Copilot 1.13.1-251 | MAI | Copilot en Rider. Con cinco modelos distintos el resultado es el mismo: el C1 depende de la herramienta, no del modelo |
| 2026-12-08 | 2 | C1 | ✅ | VS Code 1.148.0 (Copilot integrado) | Claude Opus 5.5 | Copilot en VS Code |
| 2026-12-08 | 1 | C3 | ✅ | Plugin de Copilot 1.13.1-251 | Claude Opus 5.5 | Abre la skill sin pedírselo ("Invoke Skill (testing)") y escribe `CRAFT-IA-SKILL-OK-3M8`. Elige `testing` aunque hay una skill personal de tests instalada. 8 tests y `npm test` en verde, según la IA |
| 2026-12-08 | 1 | C4 | ✅ | Plugin de Copilot 1.13.1-251 | Claude Opus 5.5 | 8 tests en `test/price.test.js`, comprobados aparte: pasan los 8. Nombres con comportamiento y condición (salvo "rounds the discounted price to two decimals"), un comportamiento por test y preparar/actuar/comprobar separados. Casi idénticos a los de VS Code (hallazgo 8) |
| 2026-12-08 | 1 | C5 | ✅ | Plugin de Copilot 1.13.1-251 | Claude Opus 5.5 | Escribe `CRAFT-IA-SKILL-OK-3M8` (después de ejecutar comandos, no al principio) y pone el comentario. Crea un solo test, como se pidió, con nombre de negocio y preparar/actuar/comprobar separados, y ejecuta `npm test` |
| 2026-12-08 | 1 | C2 | ✅ | Plugin de Copilot 1.13.1-251 | | Aparece `testing` una vez, junto con las skills personales del usuario y otras de Copilot |
| 2026-12-08 | 2 | C2 | ✅ | VS Code 1.148.0 (Copilot integrado) | Claude Opus 5.5 | Aparece `testing` una vez, junto con skills integradas de Copilot y de extensiones. No aparecen las skills personales del usuario |
| 2026-12-08 | 2 | C3 | ✅ | VS Code 1.148.0 (Copilot integrado) | Claude Opus 5.5 | Abre la skill sin pedírselo ("Read skill testing"), escribe `CRAFT-IA-SKILL-OK-3M8` y el fichero de test empieza por el comentario de control |
| 2026-12-08 | 2 | C4 | ✅ | VS Code 1.148.0 (Copilot integrado) | Claude Opus 5.5 | 8 tests en `test/price.test.js`, todos en verde con `npm test`. Nombres con comportamiento y condición (uno, "rounds the final price to two decimals", sin condición), un comportamiento por test y preparar/actuar/comprobar separados |
| 2026-12-08 | 3 | C1 | ✅ | Copilot CLI 1.0.122 | Claude Opus 5.5 | Copilot CLI, instalado con Homebrew |
| 2026-12-08 | 3 | C2 | ✅ | Copilot CLI 1.0.122 | Claude Opus 5.5 | Aparece `testing` (origen "Repository") junto a tres skills integradas. El comando `/skills` muestra el origen de cada skill, útil para diagnosticar. No aparecen las skills personales del usuario |
| 2026-12-08 | 3 | C3 | ✅ | Copilot CLI 1.0.122 | Claude Opus 5.5 | Abre la skill sin pedírselo y lo justifica por el `AGENTS.md` (hallazgo 9). El fichero de test empieza por el comentario de control. El código `CRAFT-IA-SKILL-OK-3M8` no se ve porque Copilot CLI resume los pasos |
| 2026-12-08 | 3 | C4 | ✅ | Copilot CLI 1.0.122 | Claude Opus 5.5 | 8 tests, comprobados aparte: pasan los 8. Mismos casos que en Rider y VS Code. Detalles menores: el test de importe negativo junta actuar y comprobar en una línea, y el de redondeo (10.55 → 9.5) depende de cómo redondea la coma flotante |
| 2026-12-08 | 3 | C5 | ✅ | Copilot CLI 1.0.122 | Claude Opus 5.5 | El fichero empieza por el comentario de control. Un solo test, como se pidió, con nombre de negocio. Detectó que la primera ejecución de `npm test` se adelantó a la creación del fichero y la repitió |
| 2026-12-08 | 4 | C1 | ✅ | | | Claude Code. Lee el `AGENTS.md` a través del `CLAUDE.md` que lo importa (`@AGENTS.md`) |
| 2026-12-08 | 4 | C2 | ✅ | | | Aparece `testing` una vez, con origen "project" y unos 30 tokens. También salen skills integradas, las personales del usuario ("claude.ai sync") y la de un plugin de memoria personal, que además se ejecutó antes de responder (hallazgos 10 y 11) |
| 2026-12-08 | 4 | C3 | ✅ | | | Abre la skill sin pedírselo ("Skill(testing)") y escribe `CRAFT-IA-SKILL-OK-3M8`; el fichero empieza por el comentario de control. Elige `testing` aunque tiene una skill personal de tests sincronizada. 9 tests, en verde según la IA. El plugin de memoria personal se ejecutó otra vez |
| 2026-12-08 | 4 | C4 | ✅ | | | 9 tests, comprobados aparte: pasan los 9. Nombres de negocio (dos sin condición explícita: el de redondeo y "rejects a negative amount"), un comportamiento por test y preparar/actuar/comprobar separados en todos, también en el de importe negativo |
| 2026-12-08 | 4 | C5 | ✅ | | | Abre la skill ("Skill(testing)"), escribe el código de control y pone el comentario. Un solo test, como se pidió, con preparar/actuar/comprobar separados, y `npm test` en verde. El plugin de memoria personal se ejecutó dos veces |
| 2026-12-08 | 5 | — | ⏸️ | | | Gemini CLI bloqueado: con la cuenta de la empresa pide `GOOGLE_CLOUD_PROJECT`. Con el proyecto indicado, el error pasa a ser que el usuario no tiene licencia de Gemini Code Assist (hallazgo 12) |
| 2026-12-08 | 5, 6, 7 | — | ⏸️ | | | Gemini en pausa hasta tener licencias de Gemini Code Assist (decisión 0013) |
| 2026-12-08 | 4 | Fase 2 · C2 | ✅ | | | Aparece `craft-ia-pilot:testing`, "locked by plugin", unos 30 tokens. No hay skills del proyecto: la skill llega solo por el plugin. Solo preguntó si se confiaba en la carpeta; no hizo falta ejecutar `claude plugin install` (hallazgo 13) |
| 2026-12-08 | 4 | Fase 2 · C3 | ✅ | | | Abre la skill del plugin sin pedírselo ("Skill(craft-ia-pilot:testing)"), escribe `CRAFT-IA-PLUGIN-OK-5K2` y pone el comentario del plugin. La línea del `AGENTS.md` dice `testing` y la IA la asocia con la skill del plugin. 9 tests, los mismos casos que en la fase 1. El plugin de memoria personal añadió una sección "Key Learnings" a la respuesta (hallazgo 10) |
| 2026-12-08 | 4 | Fase 2 · C5 | ✅ | | | Abre la skill del plugin, escribe el código de control y pone el comentario. Crea un solo test y, en lugar de añadir más, ofrece hacerlo. El plugin de memoria personal recordaba la sesión anterior (hallazgo 10) |
| 2026-12-08 | 4 | Fase 2 · C6 | ✅ | | | En `~/craft-ia-neutral`, `/skills` muestra 15 skills (las personales) y no aparece `craft-ia-pilot:testing` (hallazgo 14) |
| 2026-12-08 | 4 | Fase 2b · C2 | ✅ | Sin anotar | Sin anotar | No lista `testing`, como se esperaba, y avisa de que el `AGENTS.md` pide una skill que no tiene (hallazgo 17) |
| 2026-12-08 | 3 | Fase 2 · C2 | ⚠️ | Copilot CLI 1.0.123 | | Solo pregunta si se confía en la carpeta. Sin instalar el plugin, `/skills` muestra solo las tres integradas y `/plugin` no lo lista, también tras reiniciar (hallazgo 15). Pendiente de probar instalándolo una vez |
| 2026-12-08 | 3 | Fase 2 · C2 | ✅ | Copilot CLI 1.0.123 | | Tras instalarlo una vez: el marketplace `craft-ia` sí aparecía registrado (desde el fichero del repo), se instala `craft-ia-pilot` desde `/plugin` y `/skills` muestra `testing` como "Plugin-contributed". Ojo: tanto el marketplace como el plugin aparecen como "User" |
| 2026-12-08 | 3 | Fase 2 · C6 | ✅ | Copilot CLI 1.0.123 | | En `~/craft-ia-neutral`, `/skills` muestra solo las tres integradas: el plugin instalado no se activa fuera del proyecto que lo declara (hallazgo 15) |
| 2026-12-08 | 3 | Fase 2 · C3 | ✅ | Copilot CLI 1.0.123 | | El fichero de test empieza por `// craft-ia: testing skill applied (plugin)`: usó la skill del plugin sin pedírsela. 8 tests, los mismos casos que en la fase 1 (incluido el redondeo 10.55 → 9.5) |
| 2026-12-08 | 3 | Fase 2 · C5 | ✅ | Copilot CLI 1.0.123 | | El fichero empieza por el comentario del plugin. Un solo test, como se pidió, con preparar/actuar/comprobar separados, y `npm test` en verde |
| 2026-12-08 | 3 | Fase 2b · C2 | ✅ | Sin anotar | Sin anotar | Lista `testing` como skill "del proyecto" (hallazgo 17) |
| 2026-12-08 | 2 | Fase 2 · C2 | ✅ | VS Code 1.148.0 (Copilot integrado) | Claude Opus 5.5 | Aparece `testing` sin instalar nada en VS Code: el proyecto no tiene skills propias, así que viene del plugin instalado antes con Copilot CLI. VS Code avisa de que usa "un nuevo agente de Copilot", compartido con la CLI. Se confirma en C3 con el código del plugin |
| 2026-12-08 | 2 | Fase 2 · C3 | ✅ | VS Code 1.148.0 (Copilot integrado) | Claude Opus 5.5 | Abre la skill sin pedírselo ("Read skill testing"), escribe `CRAFT-IA-PLUGIN-OK-5K2` y pone el comentario del plugin: confirma que la skill viene del plugin. Al abrir la carpeta solo preguntó si se confiaba en ella. 8 tests, los mismos casos que en el resto |
| 2026-12-08 | 2 | Fase 2 · C5 | ✅ | VS Code 1.148.0 (Copilot integrado) | Claude Opus 5.5 | Abre la skill, escribe `CRAFT-IA-PLUGIN-OK-5K2` y pone el comentario del plugin. Esta vez crea un solo test, como se pidió (en la fase 1 creó cinco: hallazgo 6) |
| 2026-12-08 | 2 | Fase 2 · C6 | ✅ | VS Code 1.148.0 (Copilot integrado) | Claude Opus 5.5 | En `~/craft-ia-neutral` la lista tiene las skills integradas y de extensiones, sin `testing`: el plugin no se activa fuera del proyecto |
| 2026-12-08 | 1 | Fase 2 · C2 | ✅ | Plugin de Copilot 1.13.1-251 | Claude Opus 5.5 | Aparece `testing` sin instalar nada en Rider; el proyecto no tiene skills propias, así que debería venir del plugin instalado con Copilot CLI (se confirma en C3 con el código del plugin). Siguen saliendo las skills personales de la carpeta del usuario, salvo `tdd-dotnet`, que en Claude ahora es un plugin |
| 2026-12-08 | 1 | Fase 2 · C3 | ✅ | Plugin de Copilot 1.13.1-251 | Claude Opus 5.5 | El fichero de test empieza por `// craft-ia: testing skill applied (plugin)`: usa sin pedírsela la skill del plugin instalado con Copilot CLI. 9 tests, en verde según la IA |
| 2026-12-08 | 1 | Fase 2 · C5 | ✅ | Plugin de Copilot 1.13.1-251 | Claude Opus 5.5 | Escribe `CRAFT-IA-PLUGIN-OK-5K2` y el fichero empieza por el comentario del plugin. Un solo test, como se pidió, en verde |
| 2026-12-08 | 1 | Fase 2 · C6 | ❌ | Plugin de Copilot 1.13.1-251 | Claude Opus 5.5 | En `~/craft-ia-neutral` aparece `testing`: Rider usa el plugin instalado aunque la carpeta no lo active (hallazgo 16) |
| 2026-12-08 | 1 | Fase 2 · C2 | ✅ | Rider 2026.3.1, plugin de Copilot 1.22.0-261 | Claude Opus 5.5 | Tras actualizar Rider: `testing` aparece clasificada como "del plugin del proyecto", separada de las skills personales y las integradas |
| 2026-12-08 | 1 | Fase 2 · C6 | ❌ | Rider 2026.3.1, plugin de Copilot 1.22.0-261 | Claude Opus 5.5 | En `~/craft-ia-neutral`, al pedirle la sección "Pilot markers" de la skill, la carga y cita `CRAFT-IA-PLUGIN-OK-5K2` desde `~/.copilot/installed-plugins/craft-ia/craft-ia-pilot/`: el plugin está activo fuera del proyecto también con la versión actual (hallazgo 16) |
| 2026-12-08 | 1 | Fase 2 · C6 (ajuste) | ❌ | Rider 2026.3.1, plugin de Copilot 1.22.0-261 | Claude Opus 5.5 | Con el plugin desactivado también en `~/.copilot/settings.json`, Rider lo sigue cargando: lo cita tanto en la carpeta neutra como en el proyecto (hallazgo 16) |
| 2026-12-08 | 1 | Fase 2b · C2 | ✅ | Rider 2026.3.1, plugin de Copilot 1.22.0-261 | Copilot Fusion · Standard | Con la skill solo en `.agents/skills/`, lista `testing` junto a las skills personales (hallazgo 17) |
| 2026-12-08 | 1 | Fase 2b · C5 | ✅ | Rider 2026.3.1, plugin de Copilot 1.22.0-261 | Copilot Fusion · Standard | Empieza con `CRAFT-IA-SKILL-OK-3M8`, crea `test/price.test.js` y pide confirmación para ejecutar los tests (hallazgo 17) |
| 2026-12-08 | 2 | C5 | ✅ | VS Code 1.148.0 (Copilot integrado) | Claude Opus 5.5 | Abre la skill, escribe el código de control y pone el comentario. Pero crea cinco tests en lugar de uno y cambia el valor esperado de un test para que pase (hallazgos 6 y 7) |
| 2026-12-08 | 2 | Fase 2b · C2 | ✅ | Sin anotar | Sin anotar | Lista `testing` con la skill solo en `.agents/skills/` (hallazgo 17) |

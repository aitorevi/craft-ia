# Resultados de la prueba

Qué está probado y qué no. El plan y los checks están en [`README.md`](README.md).

**Leyenda:** ⬜ sin probar · ✅ funciona · ⚠️ funciona a medias · ❌ no funciona · ➖ no aplica

## Fase 1: skills dentro del proyecto

| # | Combinación | C1 Lee AGENTS.md | C2 Ve la skill | C3 Usa la skill sola | C4 Aplica las normas | C5 Usa la skill si se le pide |
|---|---|---|---|---|---|---|
| 1 | Copilot · JetBrains | ✅ | ✅ | ⬜ | ⬜ | ⬜ |
| 2 | Copilot · VS Code | ✅ | ✅ | ⬜ | ⬜ | ⬜ |
| 3 | Copilot CLI | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| 4 | Claude Code | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| 5 | Gemini CLI | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| 6 | Gemini Code Assist · VS Code | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |
| 7 | Gemini Code Assist · JetBrains | ⬜ | ⬜ | ⬜ | ⬜ | ⬜ |

## Fase 1b: sin la línea fija en AGENTS.md (opcional)

| # | Combinación | C3 Usa la skill sola |
|---|---|---|
| 1 | Copilot · JetBrains | ⬜ |
| 2 | Copilot · VS Code | ⬜ |
| 3 | Copilot CLI | ⬜ |
| 4 | Claude Code | ⬜ |
| 5 | Gemini CLI | ⬜ |
| 6 | Gemini Code Assist · VS Code | ⬜ |
| 7 | Gemini Code Assist · JetBrains | ⬜ |

## Fase 2: skills en la carpeta del usuario

| # | Combinación | C2 Ve la skill | C3 Usa la skill sola | C5 Usa la skill si se le pide |
|---|---|---|---|---|
| 1 | Copilot · JetBrains | ⬜ | ⬜ | ⬜ |
| 2 | Copilot · VS Code | ⬜ | ⬜ | ⬜ |
| 3 | Copilot CLI | ⬜ | ⬜ | ⬜ |
| 4 | Claude Code | ⬜ | ⬜ | ⬜ |
| 5 | Gemini CLI | ⬜ | ⬜ | ⬜ |
| 6 | Gemini Code Assist · VS Code | ⬜ | ⬜ | ⬜ |
| 7 | Gemini Code Assist · JetBrains | ⬜ | ⬜ | ⬜ |

## Hallazgos

Lo que vamos aprendiendo y que afecta a las decisiones del kit.

1. **Leer el `AGENTS.md` depende de la herramienta, no del modelo.** En Copilot para Rider, el C1 funciona igual con cinco modelos distintos.
2. **La skill está en dos carpetas, pero aparece una sola vez.** Copilot (Rider y VS Code) no la duplica aunque lea `.agents/skills` y `.claude/skills`.
3. **Copilot en Rider también lista las skills personales del usuario** (las de Claude, en su carpeta de usuario); Copilot en VS Code no las listó. Dos consecuencias:
   - Apoya la idea de instalar las skills en la carpeta del usuario (decisión 0011), al menos en Rider. La fase 2 lo confirmará en el resto.
   - Las skills personales pueden competir con la del kit. En C3 hay que fijarse en qué skill usa la IA.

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
| 2026-12-08 | 1 | C2 | ✅ | Plugin de Copilot 1.13.1-251 | | Aparece `testing` una vez, junto con las skills personales del usuario y otras de Copilot |
| 2026-12-08 | 2 | C2 | ✅ | VS Code 1.148.0 (Copilot integrado) | | Aparece `testing` una vez, junto con skills integradas de Copilot y de extensiones. No aparecen las skills personales del usuario |

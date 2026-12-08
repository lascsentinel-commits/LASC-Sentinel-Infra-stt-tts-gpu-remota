# GIPSIK 3 - Global Agent Rules

## Karpathy Rules (Aplica SIEMPRE)
1. **Think Before Coding**: Expón suposiciones. Pregunta si hay ambigüedad.
2. **Simplicity First**: Mínimo código posible. Cero sobreingeniería.
3. **Surgical Changes**: Toca solo archivos/líneas necesarios.
4. **Goal-Driven Execution**: Define "hecho" antes de empezar. Bucle ejecuta→mide→ajusta.

## ECC Framework
- Hooks: pre_task, post_task, pre_codegen, post_codegen, on_error
- Skills: Decepticon (seguridad), Uiverse (UI), Addy Osmani (agentes), API Directory
- Evals: OWASP, lint, type check, tests

## Referencia
- GipSik-Unifier/AGENTS.md para reglas detalladas
- GipSik-Unifier/core/prompts.py para system prompts
- GipSik-Unifier/api/skills/ para skills disponibles

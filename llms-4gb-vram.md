# LLMs para programación que corren en GTX 1050 (4GB VRAM)

## Modelos quantizados (Q4_K_M) que entran en 4GB

### Python
| Modelo | Tamaño | Uso |
|--------|--------|-----|
| **Qwen2.5-Coder-7B** | 7B Q4 (~4.2GB) | Python, JS, SQL, general |
| **DeepSeek-Coder-6.7B** | 6.7B Q4 (~3.9GB) | Python, debugging |
| **CodeLlama-7B-Python** | 7B Q4 (~4GB) | Python especializado |
| **Phi-3-medium-4k** | 3.8B Q4 (~2.5GB) | Python + SQL |

### SQL
| Modelo | Tamaño | Uso |
|--------|--------|-----|
| **SQLCoder-7B** | 7B Q4 (~4GB) | SQL exclusivo |
| **SQLCoder-2-7B** | 7B Q4 (~4GB) | SQL + explicaciones |
| **Phi-3-mini-4k** | 3.8B (~2.2GB) | SQL básico |

### JavaScript / TypeScript
| Modelo | Tamaño | Uso |
|--------|--------|-----|
| **DeepSeek-Coder-6.7B** | 6.7B Q4 | JS, TS, React |
| **CodeGemma-7B** | 7B Q4 | JS, Python |
| **Stable Code 3B** | 3B (~1.8GB) | JS, TS liviano |

### Multi-lenguaje (18 models total)
| # | Modelo | Params | VRAM (Q4) | Especialidad |
|---|--------|--------|-----------|-------------|
| 1 | **Qwen2.5-Coder-7B** | 7B | ~4.2GB | Python, JS, SQL |
| 2 | **DeepSeek-Coder-6.7B** | 6.7B | ~3.9GB | Python, JS, TS |
| 3 | **CodeLlama-7B** | 7B | ~4GB | General code |
| 4 | **CodeGemma-7B** | 7B | ~4GB | Python, JS |
| 5 | **StarCoder2-7B** | 7B | ~4GB | 619 lenguajes |
| 6 | **SQLCoder-7B** | 7B | ~4GB | SQL |
| 7 | **Mistral-7B** | 7B | ~4GB | General + código |
| 8 | **Granite-8B-Code** | 8B | ~4.5GB | Enterprise IBM |
| 9 | **OctoCoder-6.8B** | 6.8B | ~3.8GB | 80+ lenguajes |
| 10 | **WaveCoder-7B** | 7B | ~4GB | Instrucciones code |
| 11 | **CodeQwen-7B** | 7B | ~4GB | Code general |
| 12 | **Phi-3-medium-4k** | 3.8B | ~2.5GB | Python, SQL |
| 13 | **Phi-3-mini-4k** | 3.8B | ~2.2GB | SQL, JS |
| 14 | **Llama-3.2-3B** | 3B | ~1.8GB | General small |
| 15 | **Stable Code 3B** | 3B | ~1.8GB | JS, TS |
| 16 | **TinyLlama-1.1B** | 1.1B | ~0.8GB | Código básico |
| 17 | **Qwen2.5-Coder-1.5B** | 1.5B | ~1GB | Python small |
| 18 | **DeepSeek-Coder-1.3B** | 1.3B | ~0.9GB | Code tiny |

### Instalación rápida con Ollama
```bash
# Python
ollama pull qwen2.5-coder:7b
ollama pull deepseek-coder:6.7b

# SQL
ollama pull sqlcoder:7b

# JS/TS
ollama pull codegemma:7b

# Multi
ollama pull llama3.2:3b
```

# Launch & Usage Guide — RHUFT/OPF Toolset

## 1. Shortcuts now on your Desktop (double-click to start)

| shortcut | what it opens | interface |
|---|---|---|
| `Launch Jupyter.bat` | browser notebook for Python | **view + learn** |
| `Launch Julia REPL.bat` | Julia terminal | **view + learn** |
| `Open RHUFT December (Qoder).bat` | Qoder IDE on the December folder | **view + edit + Lean** |
| `Launch Wolfram REPL.bat` | Wolfram Language terminal | **view + learn** |

Everything else (jq, symengine, jax, wolframscript headless, the verification
scripts) has **no GUI** — the AI runs those automatically; you never need to touch them.

---

## 2. Where each system lives

| system | location |
|---|---|
| December workspace (all documents) | `C:\Users\user-pc\Desktop\Research 23-October\December` |
| Python science venv (sympy / symengine / jax) | `C:\Users\user-pc\venvs\science\Scripts\python.exe` |
| Julia | `C:\Users\user-pc\AppData\Local\Programs\Julia-1.13.4\bin\julia.exe` |
| Lean 4 + Lake | `%LOCALAPPDATA%\Microsoft\WinGet\Packages\Lean.Lean_*\lean-4.36.0-windows\bin\` |
| Wolfram Engine 15 | `C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe` |
| jq | on PATH (after a fresh terminal) |

---

## 3. How to use each (start here)

### Jupyter (best for learning Python work)
1. Double-click `Launch Jupyter.bat`.
2. Browser opens in the December folder.
3. New notebook → in a cell:
   ```python
   import sympy, symengine, jax, jax.numpy as jnp
   x = sympy.Symbol("x"); print(sympy.integrate(sympy.sin(x)**2, x))
   ```
4. `Shift+Enter` runs the cell and shows the result inline.

### Julia REPL (best for learning Julia)
1. Double-click `Launch Julia REPL.bat`.
2. Type `1+1`, `sqrt(2)`, or paste from `07_cascade.jl`.
3. `Ctrl+D` (or `exit()`) to quit.

### Qoder IDE (Lean, and editing/viewing everything)
1. Double-click `Open RHUFT December (Qoder).bat`.
2. Install the **`lean4` extension** (Extensions → search "lean4" → Install) — this is what turns Qoder into the Lean editor.
3. Open any `.md` / `.py` / `.jl` / `.lean` file to read it; open `lean-rhuft/*.lean` to do Lean.
4. Lean gives live feedback (errors, goals) as you type.

### Wolfram REPL (interactive symbolic math)
1. Double-click `Launch Wolfram REPL.bat`.
2. Type Wolfram Language, e.g. `Integrate[Sin[x]^2, x]`, then Enter.

---

## 4. The research pipeline (terminal, no install needed)

```bash
# read the actual literature — replaces the blocked web-search tool
curl -s "https://api.openalex.org/works?search=renormalization%20group&per-page=5" | jq -r '.results[].display_name'
curl -s "https://export.arxiv.org/api/query?search_query=all:%22renormalization+group%22&max_results=5"
```

---

## 5. What the AI auto-runs (no action from you)

- `verify_selfmeasurement.wl`, `hypermeasure.wl`, `density_measurement.wl`,
  `multiscale_oppositional.wl` (Wolfram)
- `07_tool_verification.py`, `07_cascade.jl` (symengine/jax/Julia)
- `test_selfmeasurement.py` (pytest)
- `curl | jq` literature queries

The AI will continue to run these itself; use the four shortcuts above only when
*you* want to watch, learn, or experiment interactively.

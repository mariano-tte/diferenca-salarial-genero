# 02 — Diferença salarial por gênero e setor

**Pergunta:** qual a diferença salarial entre homens e mulheres, depois de controlar escolaridade, experiência, ocupação, setor e sindicalização?
**Dados:** CPS 1985 (pacote `AER`): 534 trabalhadores dos EUA, sem download.
**Método:** comparação bruta por gênero e setor; regressão de log-salário com controles.

**Resultados**
- Diferença ajustada: mulheres ganham cerca de **19,5% menos** que homens com características semelhantes (coeficiente -0,217 em log, p < 0,001).
- O resultado está em `saidas/salario_medio_genero_setor.csv` (médias brutas) e `saidas/regressao_salarios.csv`.

**Como rodar:** `Rscript analise.R`.

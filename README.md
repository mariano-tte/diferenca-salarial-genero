# Diferença salarial por gênero e setor

Estimativa da diferença salarial entre homens e mulheres, controlando escolaridade, experiência, ocupação, setor e sindicalização.

## Pergunta

Qual é a diferença salarial entre homens e mulheres depois de controlar as características observadas dos trabalhadores?

## Dados

Current Population Survey (CPS) de 1985, nos Estados Unidos: 534 trabalhadores. Disponível no pacote `AER`; não requer download.

## Metodologia

- Comparação bruta do salário médio por gênero e setor.
- Regressão do log do salário sobre gênero, escolaridade, experiência (e quadrado), ocupação, setor e sindicalização.
- A diferença percentual é calculada como `exp(coeficiente) - 1`.

## Resultados

- Salário médio bruto: homens ganham mais em todos os setores (por exemplo, no setor de manufatura, cerca de US$ 10,85/h contra US$ 7,69/h para mulheres).
- Diferença ajustada: mulheres ganham cerca de **19,5% menos** que homens com as mesmas características observadas (coeficiente de -0,217 em log; p < 0,001).
- R² ajustado do modelo: 0,36.

## Limitações

- Os controles não capturam todos os fatores (por exemplo, histórico de interrupções de carreira ou preferências); parte da diferença pode refletir discriminação, escolhas ou fatores não observados.
- Os dados são de 1985 e de um único país.
- O resultado é uma associação, não um efeito causal.

## Estrutura

- `analise.R`: script completo.
- `saidas/`: média bruta por gênero e setor, e tabela da regressão.

## Como reproduzir

Requer R e o pacote `AER`.

```r
install.packages("AER")
```

```bash
Rscript analise.R
```

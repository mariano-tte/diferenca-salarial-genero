# Projeto 02 — Diferença salarial por gênero e setor (CPS 1985)
# Dados: CPS1985 (AER), 534 trabalhadores dos EUA, sem download.
# Pergunta: qual a diferença salarial entre homens e mulheres depois de controlar por escolaridade, experiência e setor?
library(AER)
data("CPS1985", package = "AER")
cps <- CPS1985
cps$lwage <- log(cps$wage)

# Diferença bruta de salário médio por gênero e setor
bruta <- aggregate(wage ~ gender + sector, data = cps, FUN = mean)
print(bruta)

# Diferença ajustada: regressão log-salário
m <- lm(lwage ~ gender + education + experience + I(experience^2) + occupation + sector + union, data = cps)
print(summary(m))
pct <- 100 * (exp(coef(m)["genderfemale"]) - 1)
cat(sprintf("Diferença ajustada (mulheres vs. homens): %.1f%%\n", pct))

dir.create("saidas", showWarnings = FALSE)
write.csv(bruta, "saidas/salario_medio_genero_setor.csv", row.names = FALSE)
write.csv(as.data.frame(summary(m)$coefficients), "saidas/regressao_salarios.csv")

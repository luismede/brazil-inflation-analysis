install.packages("rbcb")

library(rbcb)

start_date <- "2000-01-01"
file_path <- "data/ipca.csv"

ipca_data <- get_series(
    c(ipca = 433),
    start_date
)

cat("Número de registros:", nrow(ipca_data), "\n")
cat("Média da inflação:", mean(ipca_data$ipca), "\n")

maior_inflacao <- ipca_data[which.max(ipca_data$ipca), ]
cat("Maior inflação:", maior_inflacao$ipca, "Data:", as.character(maior_inflacao$date), "\n")

menor_inflacao <- ipca_data[which.min(ipca_data$ipca), ]
cat("Menor inflação:", menor_inflacao$ipca, "Data:", as.character(menor_inflacao$date), "\n")

meses_com_deflacao <- sum(ipca_data$ipca < 0, na.rm = TRUE)
cat("Quantidade de mesês com deflação:", meses_com_deflacao)

dir.create(dirname(file_path), recursive = TRUE, showWarnings = FALSE)

write.csv(ipca_data, file = file_path, row.names = FALSE)
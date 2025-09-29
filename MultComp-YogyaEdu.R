library(psych)
library(MVN)
library(MVTests)
library(vegan)
library(dplyr)

data_kuesioner <- read.csv("D:/PKL/Data Kuesioner.csv")

data_kuesioner <- data_kuesioner %>%
  mutate(
    total_skor = rowSums(select(., X1:X9)),
    pelayanan  = rowMeans(select(., X1:X5)),
    petugas    = rowMeans(select(., X6:X9))
  )

cor_results <- lapply(paste0("X", 1:9), function(x) {
  list(
    var = x,
    cor  = cor(data_kuesioner[[x]], data_kuesioner$total_skor),
    test = cor.test(data_kuesioner[[x]], data_kuesioner$total_skor)
  )
})

alpha_pelayanan <- alpha(data_kuesioner %>% select(X1:X5))$total$raw_alpha
alpha_petugas   <- alpha(data_kuesioner %>% select(X6:X9))$total$raw_alpha

round(c(alpha_pelayanan, alpha_petugas), 3)

uji_asumsi <- function(y, group) {
  dat <- data.frame(group = group, y)
  list(
    normalitas = mvn(data = dat, subset = "group", mvnTest = "hz")$multivariateNormality,
    boxM       = summary(BoxM(data = y, group = group))
  )
}

y <- data_kuesioner %>% select(pelayanan, petugas)

asumsi_jk  <- uji_asumsi(y, data_kuesioner$JENIS.KELAMIN)
asumsi_usia <- uji_asumsi(y, data_kuesioner$USIA)
asumsi_opd  <- uji_asumsi(y, data_kuesioner$OPD)
asumsi_pddk <- uji_asumsi(y, data_kuesioner$PENDIDIKAN.TERAKHIR)

permanova_formula <- list(
  jk   = cbind(data_kuesioner["pelayanan"], data_kuesioner["petugas"]) ~ factor(JENIS.KELAMIN),
  opd  = cbind(data_kuesioner["pelayanan"], data_kuesioner["petugas"]) ~ factor(OPD),
  usia = cbind(data_kuesioner["pelayanan"], data_kuesioner["petugas"]) ~ factor(USIA),
  pddk = cbind(data_kuesioner["pelayanan"], data_kuesioner["petugas"]) ~ factor(PENDIDIKAN.TERAKHIR)
)

hasil_permanova <- lapply(permanova_formula, function(f) {
  adonis2(f, data = data_kuesioner, method = "euclidean")
})
hasil_permanova

# Hulpfuncties voor de tutorialpagina's: getallen in de tekst komen
# rechtstreeks uit de R-output, zodat tekst en output altijd overeenkomen.
suppressPackageStartupMessages(library(restriktor))

fmt_num <- function(x, digits = 2) formatC(x, format = "f", digits = digits)

fmt_p <- function(p) {
  if (p < .001) return("*p* < .001")
  paste0("*p* = ", sub("^0", "", formatC(p, format = "f", digits = 3)))
}

# bijv. fmt_test(out, "A")  ->  "F-bar = 6.43, p = .031"
fmt_test <- function(object, type, stat = "$\\bar{F}$") {
  x <- object[[type]]
  paste0(stat, " = ", fmt_num(x$Ts), ", ", fmt_p(x$pvalue))
}

# GORIC(A)-gewichten en hun verhoudingen
gw <- function(object) {
  w <- object$result[[grep("^gori[a-z]*\\.weights$", names(object$result))[1]]]
  setNames(w, object$result$model)
}
ratio_gw <- function(object, a, b) {
  r <- gw(object)[[a]] / gw(object)[[b]]
  if (r >= 1000) format(signif(r, 3), big.mark = ",", scientific = FALSE) else fmt_num(r)
}

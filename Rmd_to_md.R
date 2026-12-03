setwd("~/stack/Projects/Leonard/www.restriktor.org/tutorial")

library(restriktor)
DATA <- ZelazoKolb1972
idx <- which(DATA$Group == "Control")
DATA <- DATA[-idx, ]

myConstraints <- ' GroupActive < GroupPassive 
                   GroupPassive < GroupNo '

fit_ANOVA <- lm(Age ~ -1 + Group, data = DATA)
restr_ANOVA <- restriktor(fit_ANOVA, constraints = myConstraints)
conTest(restr_ANOVA)

myConstraints <- ' GroupPassive > GroupActive  + (.2 * 1.516)
                   GroupControl > GroupPassive + (.2 * 1.516)
                   GroupNo      > GroupControl + (.2 * 1.516) '

DATA <- ZelazoKolb1972
fit_ANOVAd <- lm(Age ~ -1 + Group, data = DATA)
restr_ANOVAd <- restriktor(fit_ANOVAd, constraints = myConstraints)
conTest(restr_ANOVAd)


AngerManagement$Age_Z <- AngerManagement$Age - mean(AngerManagement$Age)
fit_ANCOVA <- lm(Anger ~ -1 + Group + Age_Z, data = AngerManagement)
myConstraints <- ' GroupNo         < GroupPhysical
                   GroupPhysical  == GroupBehavioral
                   GroupBehavioral < GroupBoth '

restr_ANCOVA <- restriktor(fit_ANCOVA, constraints = myConstraints)
summary(restr_ANCOVA)
conTest(restr_ANCOVA)
#################################################################
attach(ExamRevision)
ExamRevision$Hours_Z   <- (Hours   - mean(Hours))   / sd(Hours)
ExamRevision$Anxiety_Z <- (Anxiety - mean(Anxiety)) / sd(Anxiety)
ExamRevision$APS_Z     <- (APS     - mean(APS))     / sd(APS)
detach(ExamRevision)

myConstraints <- ' APS_Z   > Hours_Z
                   Hours_Z > Anxiety_Z '

fit_exam <- lm(Scores ~ APS_Z + Hours_Z + Anxiety_Z, data = ExamRevision)
restr_exam <- restriktor(fit_exam, constraints = myConstraints)
summary(restr_exam)
conTest(restr_exam)
#################################################################

library(knitr)
render_markdown(strict = FALSE)
opts_knit$set(progress=FALSE, verbose=FALSE)

setwd("~/stack/Projects/Leonard/www.restriktor.org")
null <- knitr::knit(input="index.Rmd", output="index.md", quiet=TRUE)

setwd("~/stack/Projects/Leonard/www.restriktor.org/tutorial")
null <- knitr::knit(input="install.Rmd", output="install.md", quiet=TRUE)
null <- knitr::knit(input="restriktor.Rmd", output="restriktor.md", quiet=TRUE)
null <- knitr::knit(input="contest.Rmd", output="contest.md", quiet=TRUE)

null <- knitr::knit(input="example1.Rmd", output="example1.md", quiet=TRUE)
null <- knitr::knit(input="example2.Rmd", output="example2.md", quiet=TRUE)
null <- knitr::knit(input="example3.Rmd", output="example3.md", quiet=TRUE)
null <- knitr::knit(input="example4.Rmd", output="example4.md", quiet=TRUE)

null <- knitr::knit(input="example5.Rmd", output="example5.md", quiet=TRUE)
null <- knitr::knit(input="example6.Rmd", output="example6.md", quiet=TRUE)


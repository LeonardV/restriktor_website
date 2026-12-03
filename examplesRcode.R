library(restriktor)

## Example 1.
fit_ANOVA <- lm(Age ~ -1 + Group, data = ZelazoKolb1972)

myConstraints <- ' GroupActive  < GroupPassive
                   GroupPassive < GroupControl
                   GroupControl < GroupNo '

restr_ANOVA <- restriktor(fit_ANOVA, constraints = myConstraints)

summary(restr_ANOVA)

out <- iht(restr_ANOVA)
out

## Example 2.
AngerManagement$Age_Z <- AngerManagement$Age - mean(AngerManagement$Age)

fit_ANCOVA <- lm(Anger ~ -1 + Group + Age_Z, data = AngerManagement)

myConstraints <- ' GroupNo         < GroupPhysical
                   GroupPhysical  == GroupBehavioral
                   GroupBehavioral < GroupBoth '

restr_ANCOVA <- restriktor(fit_ANCOVA, constraints = myConstraints)

summary(restr_ANCOVA)

out <- iht(restr_ANCOVA)
out

## Example 3.
fit_ANOVAd <- lm(Age ~ -1 + Group, data = ZelazoKolb1972)

myConstraints <- ' GroupPassive > GroupActive  + (0.2 * 1.516)
                   GroupControl > GroupPassive + (0.2 * 1.516)
                   GroupNo      > GroupControl + (0.2 * 1.516) '

restr_ANOVAd <- restriktor(fit_ANOVAd, constraints = myConstraints)

summary(restr_ANOVAd)

out <- iht(restr_ANOVAd)
out

## Example 4.
Exam$Hours_Z   <- (Exam$Hours   - mean(Exam$Hours))   / sd(Exam$Hours)
Exam$Anxiety_Z <- (Exam$Anxiety - mean(Exam$Anxiety)) / sd(Exam$Anxiety)
Exam$APS_Z     <- (Exam$APS     - mean(Exam$APS))     / sd(Exam$APS)

fit_exam <- lm(Scores ~ APS_Z + Hours_Z + Anxiety_Z, data = Exam)

myConstraints <- ' APS_Z   > Hours_Z
                   Hours_Z > Anxiety_Z '

restr_exam <- restriktor(fit_exam, constraints = myConstraints)

summary(restr_exam)

out <- iht(restr_exam)
out

## Exmaple 5.
fit_burns <- rlm(PTSS ~ gender*guilt + gender*anger + gender*TBSA + age,
                 data = Burns, method = "MM")

myConstraints <-  ' smallEffect  := gender + 0*gender.guilt +
                                             1*gender.TBSA  +
                                             0*gender.anger

                    mediumEffect := gender + 1.525*gender.guilt +
                                             8.354*gender.TBSA  +
                                             1.309*gender.anger

                    largeEffect  := gender + 4*gender.guilt +
                                            35*gender.TBSA  +
                                             4*gender.anger

                    smallEffect  < mediumEffect
                    mediumEffect < largeEffect '

restr_burns <- restriktor(fit_burns, constraints = myConstraints)

summary(restr_burns)
out <- iht(restr_burns)
out

## Example 6.
fit_ANOVA <- lm(Anger ~ -1 + Group, data = AngerManagement)

myConstraints1 <- ' GroupNo         == GroupPhysical
                    GroupPhysical   == GroupBehavioral
                    GroupBehavioral == GroupBoth '

myConstraints2 <- ' GroupNo         < GroupPhysical
                    GroupPhysical  == GroupBehavioral
                    GroupBehavioral < GroupBoth '

myConstraints3 <- ' GroupNo         < GroupPhysical
                    GroupPhysical   < GroupBehavioral
                    GroupBehavioral < GroupBoth '

restr1_ANOVA <- restriktor(fit_ANOVA, constraints = myConstraints1)
restr2_ANOVA <- restriktor(fit_ANOVA, constraints = myConstraints2)
restr3_ANOVA <- restriktor(fit_ANOVA, constraints = myConstraints3)
restr4_ANOVA <- restriktor(fit_ANOVA)

goric(restr1_ANOVA, restr2_ANOVA, restr3_ANOVA, restr4_ANOVA)


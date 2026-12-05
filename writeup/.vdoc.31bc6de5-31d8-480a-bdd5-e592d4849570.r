#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#| include: false
# Step 1: Set CRAN as Default Package Source
options(repos = c(CRAN = "https://cloud.r-project.org"))

# Step 2: Install Relevant Session Packages
# install.packages("here")
# install.packages("lavaan")
# install.packages("pwr")
install.packages("effsize")

# Step 3: Attach Packages to Current Session
library(effsize)
library(here)
library(lavaan)
library(pwr)

# Step 3: Read in the Pre-Processed Data
ProcessedData <- read.csv(file = here('data/ProcessedData.csv'))
# Data was processed offline to protect participant prviacy. However, the .ipynb notebook used for data cleaning is accesible in the repository for this report.
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
# Correction Factor
J250 = gamma(125) / (sqrt(125) * gamma(124.5))

PowerResults <- pwr.t.test(
    d = .41/J250,
    sig.level = .05,
    power = .80,
    type = "two.sample", 
    alternative = "two.sided")

# The n is the number in each group. Multiply by 2 for the total number of participants to aim for.
SampleSize <- 2*PowerResults$n
#
#
#
#
#
#
#
#| include: false

# Compute Descriptive Statistics for Age
MinAge  <- min(ProcessedData$Age)
MaxAge  <- max(ProcessedData$Age)
MeanAge <- round(mean(ProcessedData$Age), 2)
SDAge   <- round(sd(ProcessedData$Age), 2)

# Compute Descriptive Statistics for Gender
table(ProcessedData$Gender)

PercentFemale            <- round(table(ProcessedData$Gender)["Female"]                 / length(ProcessedData$Gender)*100, 2)
PercentMale              <- round(table(ProcessedData$Gender)["Male"]                   / length(ProcessedData$Gender)*100, 2)
PercentNonBinary         <- round(table(ProcessedData$Gender)["Non-Binary"]             / length(ProcessedData$Gender)*100, 2)
PercentTransgenderFemale <- round(table(ProcessedData$Gender)["Transgender Female"]     / length(ProcessedData$Gender)*100, 2)
PercentPreferNotDisclose <- round(table(ProcessedData$Gender)["Prefer not to Disclose"] / length(ProcessedData$Gender)*100, 2)

# Compute Descriptive Statistics for Ethnoracial Identity
PercentAsian                       <- round(table(ProcessedData$RacialEthnic)["Asian"]                      / length(ProcessedData$RacialEthnic), 2)
PercentHispanicLatino              <- round(table(ProcessedData$RacialEthnic)["Hispanic or Latino"]         / length(ProcessedData$RacialEthnic), 2)
PercentWhite                       <- round(table(ProcessedData$RacialEthnic)["White"]                      / length(ProcessedData$RacialEthnic), 2)
PercentTwoOrMoreRaces              <- round(table(ProcessedData$RacialEthnic)["Two or More Races"]          / length(ProcessedData$RacialEthnic), 2)
PercentMiddleEastern               <- round(table(ProcessedData$RacialEthnic)["Middle Eastern"]             / length(ProcessedData$RacialEthnic), 2)
PercentBlackOrAfricanAmerican      <- round(table(ProcessedData$RacialEthnic)["Black or African American"]  / length(ProcessedData$RacialEthnic), 2)
PercentOther                       <- round(table(ProcessedData$RacialEthnic)["other"]                      / length(ProcessedData$RacialEthnic), 2)
PercentPreferNotAnswerRacialEthnic <- round(table(ProcessedData$RacialEthnic)["I Prefer not to Answer"]     / length(ProcessedData$RacialEthnic), 2)
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
ConfirmatoryTest <- t.test(
    PositiveAffect_AveragedScore ~ Condition,
    data = ProcessedData,
    alternative = "two.sided",
    conf.level = 0.95
    )

CTHedgesG       <- effsize::cohen.d(PositiveAffect_AveragedScore ~ Condition, data = ProcessedData, hedges.correction = TRUE)

CTdegfr         <- round(ConfirmatoryTest$parameter, 2)
CTTestStatistic <- round(ConfirmatoryTest$statistic, 2)
CTPValue        <- round(ConfirmatoryTest$p.value, 2)

CTHG            <- round(CTHedgesG$estimate,2 )
CTHG95_LOWER    <- round(CTHedgesG$conf.int['lower'], 2)
CTHG95_UPPER    <- round(CTHedgesG$conf.int['upper'], 2)
#
#
#
#
#
#
#
CutoffTime <- median(ProcessedData$TotalMinutesInStudy) - 2*sd(ProcessedData$TotalMinutesInStudy)
TimeFilteredData <- ProcessedData[ProcessedData$TotalMinutesInStudy > CutoffTime, ]

nrow(TimeFilteredData)

TimeFilteredConfirmatoryTest <- t.test(
    PositiveAffect_AveragedScore ~ Condition,
    data = TimeFilteredData,
    alternative = "two.sided",
    conf.level = 0.95
    )

TFdegfr         <- round(TimeFilteredConfirmatoryTest$parameter, 2)
TFTestStatistic <- round(TimeFilteredConfirmatoryTest$statistic, 2)
TFPValue        <- round(TimeFilteredConfirmatoryTest$p.value, 2)

TFHedgesG       <- effsize::cohen.d(PositiveAffect_AveragedScore ~ Condition, data = TimeFilteredData, hedges.correction = TRUE)

TFHG            <- round(CTHedgesG$estimate,2 )
TFHG95_LOWER    <- round(CTHedgesG$conf.int['lower'], 2)
TFHG95_UPPER    <- round(CTHedgesG$conf.int['upper'], 2)
#
#
#
#
#
#
#
#
#
BOOTS_ML_SEM <- function(ModelSyntax, DataSource){
    Result <- lavaan::sem(
        model     = ModelSyntax,
        data      = DataSource,
        missing   = 'fiml',
        estimator = 'ML',
        se        = 'bootstrap',
        bootstrap = 10000         # Number of resamples
    )
}

SANDWICH_SEM <- function(ModelSyntax, DataSource){
    Result <- lavaan::sem(
        model     = ModelSyntax,
        data      = DataSource,
        missing   = 'fiml',
        estimator = 'MLR',
    )
}
#
#
#
#
#
#
#

MIMICModelSyntax <-'
# Measurement
StatePositiveAffect =~ Happy + Joyful + Pleased + Content + Satisfied

# Structural Regression
StatePositiveAffect ~ MainEffect*Condition + PretestMood
'

MIMICModel <- SANDWICH_SEM(ModelSyntax = MIMICModelSyntax, DataSource = ProcessedData)
summary(MIMICModel, standardized = TRUE)

MIMICParameters <- parameterEstimates(MIMICModel, standardized = TRUE)
MIMICParameters

MIMIC_Beta   <- round(MIMICParameters[MIMICParameters$label == "MainEffect", "std.lv"], 2)
MIMIC_SE     <- round(MIMICParameters[MIMICParameters$label == "MainEffect", "se"], 2)
MIMIC_LCL    <- round(MIMICParameters[MIMICParameters$label == "MainEffect", "ci.lower"], 2)
MIMIC_UCL    <- round(MIMICParameters[MIMICParameters$label == "MainEffect", "ci.upper"], 2)
MIMIC_PValue <- round(MIMICParameters[MIMICParameters$label == "MainEffect", "pvalue"],2)
#
#
#
#
#
#
# Define Model Syntax
ParallelMediationModel <- '
    # Measurement
    StatePositiveAffect   =~ Happy + Joyful + Pleased + Content + Satisfied
    StateGratitude        =~ Grateful + Appreciative + Thankful
    StateLoneliness       =~ Lonely1 + Lonely2 + Lonely3

    # Structural Regression
    StateGratitude        ~ A_Gratitude*Condition + PretestMood
    StateLoneliness       ~ A_Loneliness*Condition + PretestMood
    StatePositiveAffect   ~ B_Gratitude*StateGratitude + B_Loneliness*StateLoneliness + Condition + PretestMood

    # Define Indirect Effects (IEs)
    IE_GRAT               := A_Gratitude * B_Gratitude
    IE_LONELY             := A_Loneliness * B_Loneliness
    '
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#
AchievedPower <- pwr.t.test(
    d = .41/J250,
    sig.level = .05,
    type = "two.sample", 
    n = 230,
    power = NULL,
    alternative = "two.sided")
AchievedPower <- round(AchievedPower$power*2, 2)
#
#
#
#
#
#
#
#
#
#
#
#
#
#
#

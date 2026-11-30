<!-- >Make sure to define se = bootstrap** --> 

# Exploratory Analysis 2A: Multiple Indicators Multiple Causes (MIMIC) Model
```
# Measurement
StatePositiveAffect =~ Happy + Joyful + Pleased + Content + Satisfied

# Structural Regression
StatePositiveAffect ~ Condition + PretestMood
```

# Exploratory Analysis 2B: Full Parallel Mediation Model
```
# Measurement
StatePositiveAffect   =~ Happy + Joyful + Pleased + Content + Satisfied
StateGratitude        =~ Grateful + Appreciative + Thankful
StateLoneliness       =~ Loneliness1 + Loneliness2 + Loneliness3

# Structural Regression
StateGratitude        ~ A_Gratitude*Condition + PretestMood
StateLoneliness       ~ A_Loneliness*Condition + PretestMood
StatePositiveAffect   ~ B_Gratitude*StateGratitude + B_Loneliness*StateLoneliness + Condition + PretestMood

# Define Indirect Effects (IEs)
IE_GRAT               := A_Gratitude * B_Gratitude
IE_LONELY             := A_Lonesliness * B_Loneliness
```
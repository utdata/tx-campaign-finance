# Notes about inflation

When we implemented adjusting for inflation using the inflateR package, we noticed some small differences in the computations compared to other tools like. In short, we are happy with what we have, but this is a full explanation.

There were small differenes with inflateR:

```
# https://www.usinflationcalculator.com/
# 135161.25 in 2022 is worth 144,875.70

# https://www.minneapolisfed.org/about-us/monetary-policy/inflation-calculator
# 135161.25 in 2022 is worth 144,875.70

# library(priceR)
# val_priceR <- priceR::adjust_for_inflation(135161.25, 2022, "US", to_date = 2024)
# 135161.25 is worth 144875.7

val_inflateR <- inflateR::adjust_inflation(135161.25, 2022, "USD", to_year = 2024)
# 135161.25 is worth 144866.9

```

Christian asked the developer why that might be. Here is the answer:

Thanks for reaching out, and glad inflateR is useful for your project.

I can see your R example. $135,161.25 from 2022 to 2024:

- inflateR: $144,866.90
- priceR: $144,875.70
- Difference: $8.80 (0.006%)

Both packages use the same underlying World Bank CPI data for the US, but they access it through different series:
inflateR uses the CPI index level (World Bank indicator FP.CPI.TOTL, base 2010=100). The World Bank publishes this rounded to 2 decimal places: 2022 = 113.08, 2024 = 121.20. The ratio is 121.20/113.08 = 1.071808.

priceR uses the annual percentage change series (FP.CPI.TOTL.ZG), which has more decimal places: 2023 = 4.1163%, 2024 = 2.9495%. Compounding these gives (1.041163)(1.029495) = 1.071873.

The difference of 0.000065 in the multiplier, applied to $135,161, gives exactly $8.80. It's a rounding artefact from the World Bank publishing the index to only 2 decimal places, not a methodological difference. Both are correctly using the same source data.

Charles Coverdale

charles.f.coverdale@gmail.com
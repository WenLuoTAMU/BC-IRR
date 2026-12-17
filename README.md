
# bcirr

`bcirr` is an R package for estimating between-case incidence rate
ratios (IRRs) using generalized estimating equations (GEEs). It is
designed specifically for across-participants multiple-baseline
single-case experimental designs (SCEDs) with small sample sizes and
implements small-sample corrections, including the Kauermann-Carroll
correction. The package includes the `OtaDuPaul2002`, `Dufrene2012`,
`Zhu2026`, and `Zhu2026Proportion` datasets to demonstrate count, rate,
percentage, and proportion outcomes, respectively.

## Installation

You can install the development version of `bcirr` directly from GitHub:

``` r
# Install devtools if you have not already
if (!requireNamespace("devtools", quietly = TRUE)) {
  install.packages("devtools")
}

# Install bcirr
devtools::install_github("WenLuoTAMU/BC-IRR")
```

By default, the package uses the Kauermann-Carroll (KC) correction for
count and rate outcomes and the Mancl-DeRouen (MD) correction for
percentage and proportion outcomes. Users can specify `se_method = "kc"`
or `se_method = "md"` to override the default.

## Usage Example 1: Count/Frequency Outcome

The package includes the dataset `OtaDuPaul2002` to demonstrate analysis
of count/frequency outcomes. The following script loads the data,
formats it, and runs the GEE model.

``` r
library(bcirr)
library(tidyverse)

# 1. Load the dataset
data("OtaDuPaul2002")

# 2. Prepare the data
# Select the relevant columns and rename them for the model
data <- OtaDuPaul2002 %>%
  select(Subject, Session, Y, Phase) %>%
  rename(
    id = Subject,
    time = Session,
    outcome = Y,
    binary = Phase
  )

# 3. Fit the GEE model
# Family is poisson because the outcome is count/frequency data
fit_auto <- bc_irr_gee(
  formula = outcome ~ binary * time,
  id = "id",
  data = data,
  family = poisson,
  outcome_type = "count", # Default
  se_method = "kc" # Kauermann-Carroll correction
)

# 4. View the results
summary(fit_auto)
```

## Usage Example 2: Count/Rate Outcome

The package includes the dataset `Dufrene2012` to demonstrate analysis
of rate outcomes. The following script loads the data, formats it, and
runs the GEE model.

``` r
library(bcirr)
library(tidyverse)

# 1. Load the dataset
data("Dufrene2012")

# 2. Prepare the data
# Select the relevant columns and rename them for the model
data_rate <- Dufrene2012 %>%
  select(Subject, Session, Y, Phase, Duration) %>%
  rename(
    id = Subject,
    time = Session,
    outcome = Y,
    binary = Phase,
    duration = Duration
  )

# 3. Fit the GEE model
# Rate outcomes require the observation session duration
fit_rate <- bc_irr_gee(
  formula = outcome ~ binary * time,
  id = "id",
  data = data_rate,
  family = poisson,
  outcome_type = "rate",
  duration_var = "duration",
  se_method = "kc" # Kauermann-Carroll correction
)

# 4. View the results
summary(fit_rate)
```

## Usage Example 3: Percentage Outcome

The package includes the dataset `Zhu2026` to demonstrate analysis of
percentage outcomes. The following script loads the data, formats it,
and runs the GEE model.

``` r
library(bcirr)
library(tidyverse)

# 1. Load the dataset
data("Zhu2026")

# 2. Prepare the data
# Select the relevant columns and rename them for the model
data_percentage <- Zhu2026 %>%
  select(Subject, Session, Y, Phase, Total) %>%
  rename(
    id = Subject,
    time = Session,
    outcome = Y,
    binary = Phase,
    total = Total
  )

# 3. Fit the GEE model
# Percentage outcomes require the total number of intervals
fit_percentage <- bc_irr_gee(
  formula = outcome ~ binary * time,
  id = "id",
  data = data_percentage,
  family = poisson,
  outcome_type = "percentage", # Outcome recorded on a 0–100 scale
  total_var = "total",
  se_method = "md" # Mancl & DeRouen correction
)

# 4. View the results
summary(fit_percentage)
```

## Usage Example 4: Proportion Outcome

The package includes the dataset `Zhu2026Proportion` to demonstrate
analysis of proportion outcomes. For illustration, the percentages in
Example 3 were divided by 100 and rounded to two decimal places. The
following script loads the data, formats it, and runs the GEE model.

``` r
library(bcirr)
library(tidyverse)

# 1. Load the dataset
data("Zhu2026Proportion")

# 2. Prepare the data
# Select the relevant columns and rename them for the model
data_proportion <- Zhu2026Proportion %>%
  select(Subject, Session, Y, Phase, Total) %>%
  rename(
    id = Subject,
    time = Session,
    outcome = Y,
    binary = Phase,
    total = Total
  )

# 3. Fit the GEE model
# Proportion outcomes require the total number of intervals
fit_proportion <- bc_irr_gee(
  formula = outcome ~ binary * time,
  id = "id",
  data = data_proportion,
  family = poisson,
  outcome_type = "proportion", # Outcome recorded on a 0–1 scale
  total_var = "total",
  se_method = "md" # Mancl & DeRouen correction
)

# 4. View the results
summary(fit_proportion)
```

## Citation

If you use `bcirr` in your work, please cite the R package.

Li, C., Chen, L., Luo, W., Baek, E., & Li, H. (2026).
*bcirr: Between-case incidence rate ratios for single-case designs* \[R
package\]. <https://github.com/WenLuoTAMU/BC-IRR>

Please also cite the following methodological papers, as appropriate.

Li, H., Li, C., Luo, W., & Baek, E. (2026). Between-case incidence rate
ratio for single case experimental designs with count outcomes: A Monte
Carlo simulation with conditional and marginal models. *Research Synthesis
Methods*. Advance online publication. <https://doi.org/10.1017/rsm.2026.10126>

Luo, W., Li, H., Baek, E., & Li, C. (2025, October 24). *Between-case
incidence rate ratio: A design comparable effect size for count outcomes
in single case experimental designs* \[Preprint\].
<https://doi.org/10.31219/osf.io/9gdkn_v2>

## Authors

- Chendong Li, James Madison University (JMU)
- Lu Chen, Texas A&M University (TAMU)
- Wen Luo, Texas A&M University (TAMU)
- Eunkyeng Baek, Texas A&M University (TAMU)
- Haoran Li, University of Minnesota (UMN)

## AI Usage Disclosure

Generative AI tools, including OpenAI’s ChatGPT (versions 5.4-5.6), were
used in an assistive capacity during the development of this R package
and its accompanying documentation. These tools supported selected
tasks, including reviewing code structure, suggesting potential
approaches to debugging and refactoring, assisting with documentation,
and improving the clarity and readability of written content.

All AI-assisted outputs were thoroughly reviewed, revised, and validated
by the authors. The authors independently made all substantive
methodological, statistical, architectural, and software-design
decisions. All code and documentation were examined and tested by the
authors before being incorporated into the package.

The authors take full responsibility for the accuracy, originality,
functionality, reproducibility, licensing compliance, and ethical and
legal integrity of all materials included in the package.

# README


# Code repository for PFAS concentration data in drinking water in the US

This repository holds replication code to create raster and shape files
of PFAS concentration in drinking water in the US from UCMR and
individual state monitoring data.

## Files are numbered according to the order in which they were run for the analysis and table/figure generation. Replication datasets and a codebook are available \[CREATE DATASET AND CODEBOOK REPO\]

# Contents

\[ADD FILES IN R/\]

# 📁 Folder structure

``` text
/pfas-raster
├── pfas_raster.Rproj   # RStudio project file
├── README.qmd          # Project documentation code
├── README.md           # Project documentation display file
├── renv.lock           # Records the exact versions of R and R packages to ensure reproducibility
├── renv/               # Directory containing renv infrastructure for the project
├── R/                  # Analysis scripts  
├── data/               # Directory containing input and output data, do not commit to git 
│   ├── final           # Finished data files
│   ├── intermediate    # Processed and analytical data files 
│   └── raw             # Raw data files 
└── figures             # Directory containing all figures 
```

# 🚀 Getting started with renv \[EDIT W REPO INFO\]

This project uses renv to manage R package dependencies, ensuring
reproducibility. Here’s how to get started:

**Clone the repository:**

``` text
git clone [repository URL]
cd [repository-name]
```

**Open the project in RStudio:** Open the `[repository-name].Rproj` file
in RStudio. This will automatically activate the renv environment.

**Restore the package library:** Run the following command in the R
console to install the correct package versions:

``` r
renv::restore()
```

This will install the exact package versions specified in the
`renv.lock` file.

**Confirm the installation:** Confirm that the packages have been
installed by running:

``` r
renv::status()
```

This will show you the status of the packages in your project.

**Work in the project:** You’re now ready to work in the project! Any
packages you install will be managed by renv.

## 🔧 Requirements

This project uses R. To begin, open `[repository-name].Rproj` in RStudio
and run the scripts in the `script/` folder in order.

## 🔐 API keys \[EDIT\]

Store your API keys (e.g., \[API name\]) in an `.Renviron` file in your
home directory:

``` text
[API_KEY_NAME]=your_key_here
```

Do not commit your `.Renviron` file to Git.

# 🚧 Branching guidelines \[EDIT\]

This project uses the Git Flow workflow. Please follow these conventions
when contributing:

**Start from the develop branch:**

``` text
git checkout develop
git pull origin develop
```

**Create a new feature branch using the `feat/` prefix:**

``` text
git checkout -b feat/short-description
```

**Push your feature branch to GitHub:**

``` text
git push -u origin feat/short-description
```

**Submit a pull request** from your feature branch into `develop`. Tag
\[reviewer GitHub username\] for review.

# 📌 Project status \[EDIT\]

This project is in active development under \[funding source / grant\].

# Authors \[EDIT\]

- Jordan E. Fischbach
- Xindy Hu
- [Jahred M. Liddie](https://jahredwithanh.github.io/), Department of
  Environmental and Occupational Health, George Washington University
  Milken Institute School of Public Health

# Contact

Jordan Fischbach  
George Washington University Milken Institute School of Public Health  
Department of Environmental and Occupational Health  
<jordan.fischbach@gwu.edu>

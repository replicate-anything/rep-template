# rep-template

Minimal unpublished folder-backed study for [replicateEverything](https://github.com/replicate-anything/replicateEverything).

- **Handle:** `rep-template` (no article DOI)
- **Authors:** ReplicateEverything Team
- **One table:** OLS of `Y` on `X` with `estimatr::lm_robust`, formatted for Shiny Display

## Run

From the study folder:

```r
replicateEverything::run_replication("local", "tab_1")
```

Shiny Display reads the baked file `outputs/tab_1.html`.

## Layout

```
replication.yml          # metadata + steps DAG
data/data.csv            # toy input
code/tab_1.R             # make_tab_1() + format_tab_1()
outputs/                 # precomputed HTML for Display
truth/tab_1.csv          # published-value expectations
tests/testthat/          # smoke tests
tests/substantive/tab_1.R  # compares the fit to truth/tab_1.csv
```

## Validate

```r
replicateEverything::check_replication(".")
replicateEverything::build_study_outputs(".")
testthat::test_dir("tests/testthat")
```

## Credits

Template study for the replicate-anything project. Not linked to a published paper.

---

Maintainer footnote: from a monorepo checkout (sibling of `registry/` and `replicateEverything/`), set `options(replicateEverything.registry_root = "../registry", replicateEverything.use_sibling_packages = TRUE)` before the commands above.

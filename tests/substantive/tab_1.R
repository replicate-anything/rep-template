# Substantive checks for tab_1 — template study
#
# Expectations live in truth/tab_1.csv. This script extracts matching cells
# from the lm_robust object and compares them. The package injects
# load_step_truth(), compare_truth_claims(), and model_term_stat() when it
# sources this file.

#' @param object An `lm_robust` fit from `make_tab_1()`.
substantive_check_tab_1 <- function(object) {
  stopifnot(inherits(object, "lm_robust"))
  truth <- load_step_truth()
  if (is.null(truth) || !nrow(truth)) {
    stop("Missing truth table for tab_1 (expected truth/tab_1.csv).", call. = FALSE)
  }
  got <- vapply(seq_len(nrow(truth)), function(i) {
    model_term_stat(
      object,
      term = truth$term[[i]],
      statistic = truth$statistic[[i]]
    )
  }, numeric(1))
  compare_truth_claims(truth, got, label = "Template Table 1")
}

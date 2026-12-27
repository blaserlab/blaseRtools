#' Retired project data loader
#'
#' @description
#' Deprecated in blaseRtools 0.0.0.9212. This function stops with migration
#' instructions before evaluating either argument or accessing a cache.
#'
#' @details
#' Install the data packages separately, for example with `rcommons`.
#' Pass installed package names to `projectData::data_attach()` in place of
#' directories or tarball paths. For multiple packages, use `suffix` for
#' additional aliases and `NA` for a package that needs no suffix.
#' For example, `projectData::data_attach(c("studyData", "referenceData"),
#' suffix = c(NA, ".ref"))` adds the suffix `.ref` to aliases for the
#' reference collection.
#'
#' @param path Ignored. Previously a vector of directories or tarball paths.
#' @param deconflict_string Ignored. Previously a vector of object name suffixes.
#' @return Always stops with an error.
#' @keywords internal
#' @export
project_data <- function(path, deconflict_string = "") {
  stop(
    "blaseRtools::project_data() is deprecated and no longer loads data.\n",
    "Install data packages separately (for example, with rcommons), then call ",
    "projectData::data_attach() with installed package names. ",
    "Use suffix for aliases in place of deconflict_string.",
    call. = FALSE
  )
}

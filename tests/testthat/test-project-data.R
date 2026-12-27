test_that("project_data stops with migration guidance before evaluating arguments", {
  expect_error(
    project_data(path = stop("path evaluated"), deconflict_string = stop("suffix evaluated")),
    "project_data\\(\\) is deprecated"
  )
  expect_error(project_data("old.tar.gz"), "projectData::data_attach", fixed = TRUE)
})

test_that("the retired data helpers are no longer exported", {
  exports <- getNamespaceExports("blaseRtools")
  expect_true("project_data" %in% exports)
  expect_false(any(c("make_pointers", "loadRData", "deconflict_datapkg") %in% exports))
})

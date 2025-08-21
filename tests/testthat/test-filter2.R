test_that("multiplication works", {
  expect_equal(2 * 2, 4)
})
test_that("filter2 works with numeric condition", {
  res <- filter2(mtcars, mpg > 30)
  expect_true(all(res$mpg > 30))
})

test_that("filter2 works with categorical condition", {
  iris_res <- filter2(iris, Species == "setosa")
  expect_true(all(iris_res$Species == "setosa"))
})

test_that("filter2 returns empty when no match", {
  empty <- filter2(mtcars, mpg > 100)
  expect_equal(nrow(empty), 0)
})
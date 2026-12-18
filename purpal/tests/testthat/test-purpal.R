test_that("palette has eight distinct hex colours in a fixed order", {
  expect_length(purpal_colours, 8)
  expect_match(purpal_colours, "^#[0-9a-f]{6}$")
  expect_false(anyDuplicated(purpal_colours) > 0)
  expect_identical(names(purpal_colours)[1:2], c("purple", "blue"))
})

test_that("purpal() returns the first n colours and never recycles", {
  expect_identical(purpal(3), unname(purpal_colours[1:3]))
  expect_named(purpal(2, named = TRUE), c("purple", "blue"))
  expect_error(purpal(9), "Combine small groups")
  expect_error(purpal(0), "whole number")
  expect_error(purpal(2.5), "whole number")
})

test_that("scales map groups to palette colours in order", {
  df <- data.frame(x = 1:3, y = 1:3, g = c("a", "b", "c"))
  p <- ggplot2::ggplot(df, ggplot2::aes(x, y, colour = g, fill = g)) +
    ggplot2::geom_point(shape = 21) +
    scale_colour_purpal() +
    scale_fill_purpal()
  built <- ggplot2::layer_data(p)
  expect_identical(built$colour, purpal(3))
  expect_identical(built$fill, purpal(3))
})

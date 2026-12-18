#' The purpal colours
#'
#' Eight colours led by a soft purple, in rainbow order. The order is what
#' makes the palette safe for colour-vision deficiency: lightness alternates
#' so that neighbouring colours stay distinct under simulated protanopia and
#' deuteranopia (OKLab Delta E >= 12, Machado et al. 2009 simulation). Every
#' colour has at least 3:1 contrast against white.
#'
#' Use the colours in this order rather than picking them individually.
#' Stacked bars and lines are safe with all eight, because only neighbouring
#' colours touch. Scatter plots and maps, where any two colours can sit side
#' by side, are safe with the first three only.
#'
#' @format A named character vector of eight hex colours.
#' @export
#' @examples
#' purpal_colours
#' purpal_colours[["purple"]]
purpal_colours <- c(
  purple = "#615190",
  blue = "#6892d8",
  teal = "#118f83",
  green = "#376317",
  gold = "#a89133",
  orange = "#80421a",
  rose = "#d47880",
  plum = "#843558"
)

#' Get the first n purpal colours
#'
#' Returns colours in palette order. Colours are never recycled: more groups
#' than colours would give two groups the same colour, so combine small
#' groups into "Other" or use facets instead.
#'
#' @param n Number of colours, from 1 to 8.
#' @param named Keep the colour names (`"purple"`, `"blue"`, ...)?
#' @return A character vector of `n` hex colours.
#' @export
#' @examples
#' purpal(3)
purpal <- function(n = length(purpal_colours), named = FALSE) {
  max_n <- length(purpal_colours)
  if (!is.numeric(n) || length(n) != 1 || is.na(n) || n < 1 || n != round(n)) {
    stop("`n` must be a whole number from 1 to ", max_n, ".", call. = FALSE)
  }
  if (n > max_n) {
    stop(
      "purpal has ", max_n, " colours but ", n, " were requested. ",
      "Combine small groups into \"Other\" or use facets.",
      call. = FALSE
    )
  }
  colours <- purpal_colours[seq_len(n)]
  if (named) colours else unname(colours)
}

#' purpal scales for ggplot2
#'
#' Discrete colour and fill scales that assign purpal colours in order.
#'
#' @param ... Passed to [ggplot2::discrete_scale()], e.g. `name`, `labels`,
#'   `breaks` or `na.value`.
#' @param aesthetics Aesthetics the scale applies to.
#' @return A ggplot2 scale.
#' @export
#' @examples
#' library(ggplot2)
#' ggplot(mpg, aes(displ, hwy, colour = drv)) +
#'   geom_point() +
#'   scale_colour_purpal()
#'
#' ggplot(mpg, aes(class, fill = drv)) +
#'   geom_bar() +
#'   scale_fill_purpal()
scale_colour_purpal <- function(..., aesthetics = "colour") {
  ggplot2::discrete_scale(aesthetics, palette = purpal, ...)
}

#' @rdname scale_colour_purpal
#' @export
scale_color_purpal <- scale_colour_purpal

#' @rdname scale_colour_purpal
#' @export
scale_fill_purpal <- function(..., aesthetics = "fill") {
  ggplot2::discrete_scale(aesthetics, palette = purpal, ...)
}

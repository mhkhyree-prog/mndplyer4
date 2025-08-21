#' Title
#' filter rows of a data frame.
#'
#' @param df a data frame 
#' @param ind a vector of indices. 
#'
#' @returns A subsetted data.frame with less rows.
#' @export 
#'
#' @examples
#' filter2(iris, 3:5)
filter2 <- function(data, condition) {
  # 'condition' is evaluated inside 'data'
  rows <- eval(substitute(condition), data, parent.frame())
  data[rows, , drop = FALSE]
}

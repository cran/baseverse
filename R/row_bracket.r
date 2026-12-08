#' Subsets a data using bracket notation
#' 
#' A wrapper function for bracket notation on two-dimensional objects, with bracketing on the rows. 
#'
#' @param data a data object
#' @param index a character, logical, or numeric vector
#' @param drop whether to return a data frame
#'
#' @returns a subset of the data
#' @export
#'
#' @examples
#' # load package
#' data(nhanes_mini)
#' 
#' # look at the first few values of dmdborn4
#' nhanes_mini |> row_bracket(1:3)
row_bracket <- function(data, index, drop = FALSE) {
  
  # evaluate index in a new environment
  index <- eval(substitute(index), envir = data, enclos = parent.frame())
  
  # return data
  data[index, , drop = drop]
  
}
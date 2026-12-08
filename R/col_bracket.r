#' Subsets a data using bracket notation
#' 
#' A wrapper function for bracket notation on two-dimensional objects, with bracketing on the columns. 
#'
#' @param data a data object
#' @param index a character, logical, or numeric vector
#' @param drop whether to return a data frame
#'
#' @returns a portion of the data
#' @export
#'
#' @examples
#' # load package
#' data(nhanes_mini)
#' 
#' # look at the first few values of dmdborn4
#' nhanes_mini |> col_bracket('dmdborn4') |> head()
col_bracket <- function(data, index, drop = FALSE) {
  
  # define environment
  env <- new.env(parent = parent.frame())
  env$data <- data
  env$x <- data
  
  # evaluate index in new environment
  index <- eval(substitute(index), envir = data, enclos = env)
  
  # return data
  data[, index, drop = drop]
  
}
#' Renames variables
#'
#' Mimics `rename()` from 'dplyr'.
#' @param data the data object
#' @param ... expressions for renaming variables in old = new format
#'
#' @returns the data
#' @export
#'
#' @examples
#' # load data
#' data(nhanes_mini)
#' 
#' # rename bpxosy1 
#' nhanes_mini |> set_names(systolic = bpxosy1)
set_names <- function(data, ...) {
  
  # evaluate the dot arguments
  dots <- eval(substitute(alist(...)))
  
  # replace the variable names
  for(new_name in names(dots)) {
    original_name <- deparse(dots[[new_name]])
    names(data)[names(data) == original_name] <- new_name
  }
  
  # return data
  data
  
}
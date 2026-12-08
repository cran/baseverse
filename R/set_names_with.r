#' Renames variables using a function
#'
#' Mimics `rename_with()` from 'dplyr'.
#' @param data the data object
#' @param function_name a function to be used on the variable names
#'
#' @returns the data
#' @export
#'
#' @examples
#' # load data
#' data(nhanes_mini)
#' 
#' # rename bpxosy1 
#' nhanes_mini |> set_names_with(toupper)
set_names_with <- function(data, function_name) {
  
  # define function call
  function_call <- list(
    substitute(function_name), 
    quote(names(data))
  ) |>
    as.call()
  
  # rename variables
  names(data) <- eval(function_call)
  
  # return data
  data
  
}
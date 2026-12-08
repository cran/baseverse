#' Selects columns in a data frame
#'
#' Reproduces the `select` argument of `subset()`.
#' @param data the data object
#' @param select an expression for selecting the columns
#'
#' @returns a portion of the data 
#' @export
#'
#' @examples
#' # load data
#' data(nhanes_mini)
#' 
#' # select bpxosy1 and ridageyr
#' nhanes_mini |> keep(c(bpxosy1, ridageyr))
#' 
#' # drop bpxosy1 and ridageyr
#' nhanes_mini |> keep(-c(bpxosy1, ridageyr))
keep <- function(data, select) {
  
  # define environment
  env <- new.env(parent = parent.frame())
  env$data <- data
  env$x <- data
  
  # define variable positions
  variable_positions <- as.list(seq_along(data))
  names(variable_positions) <- names(data)
  
  # evaluate select in a new environment
  select <- eval(substitute(select), envir = variable_positions, enclos = env)
  
  # return data
  data[, select, drop = FALSE]
  
}

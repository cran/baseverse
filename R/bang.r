#' Uses the logical not
#' 
#' A wrapper function for `!`.
#'
#' @param x a logical object
#' @aliases exclamation
#' @usage
#' bang(x)
#' exclamation(x)
#'
#' @returns a logical object
#' @export
#'
#' @examples
#' # load the data
#' data(nhanes_mini)
#' 
#' # check whether values of smq020 are not missing
#' nhanes_mini$smq020 |> is.na() |> bang()
#' 
#' # check whether values of smq020 are not missing
#' nhanes_mini |> dollar(smq020) |> is.na() |> bang()
bang <- function(x) {
  !x
}
exclamation <- bang
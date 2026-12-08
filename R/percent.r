#' Finds percents
#' 
#' Finds the percent of values in a vector equal to a specific value.
#'
#' @param x a vector
#' @param yes the yes group of interest
#' @param na_in_denominator whether to count `NA` in the denominator
#'
#' @returns a numeric vector with one value
#' @export
#'
#' @examples
#' # load the data
#' data(nhanes_mini)
#' 
#' # define country
#' nhanes_mini<-nhanes_mini |> transform(
#'   country=base_match(dmdborn4,'USA'=1,'Other'=2)
#' )
#' 
#' # find percent born in the usa
#' nhanes_mini |> dollar(country) |> percent('USA')
percent <- function(x, yes, na_in_denominator = FALSE) { 
  if(!na_in_denominator) {
    sum(x == yes & !is.na(x)) / sum(!is.na(x)) * 100   
  } else {
    sum(x == yes & !is.na(x)) / length(x) * 100   
  }
}
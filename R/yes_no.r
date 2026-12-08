#' Returns yes or no values
#' 
#' Mimics `ifelse()`, but will generally preserve the object class. 
#'
#' @param test a logical object
#' @param yes the replacement value for `TRUE`
#' @param no the replacement value for `FALSE`
#' @param as_factor whether the function will return a factor. The levels will be ordered in a `c(yes,no)` order. For the reverse order, flip the logical. 
#'
#' @returns a vector
#' @export
#'
#' @examples
#' # load the data
#' data(nhanes_mini)
#' 
#' # nonsensical test
#' nhanes_mini<-nhanes_mini |> transform(
#'   test=yes_no(dmdborn4==1,as.Date('2025-01-01'),as.Date('2026-01-01'))
#' )   
yes_no <- function(test, yes, no, as_factor = FALSE) {
  
  # define the vector's groups
  new_vector <- rep(yes, length(test))
  new_vector[!test] <- no
  
  # optionally convert the vector to a factor
  if(as_factor) {
    new_vector <- factor(new_vector, levels = c(yes, no))
  }
  
  # return the object
  new_vector
  
}
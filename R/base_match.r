#' Defines factors using value-label mapping
#'
#' A base-R approximation of `case_match()` from 'dplyr'. Unlike `case_match()`, `base_when()` returns a factor. The levels will be ordered according to the order included in `...` (see below).
#' 
#' @param x the original vector
#' @param ... the codebook, specified as a named vector, with each element in `'label'=value` format, with the levels listed in the desired order
#' @param as_factor logical, controlling whether the function should return a factor
#' @param string_for_na string value that will be converted to NA
#'
#' @returns a factor
#' @export
#'
#' @examples
#' # load data
#' data(nhanes_mini)
#' 
#' # define country
#' nhanes_mini<-nhanes_mini |> transform(
#'   country=base_match(dmdborn4,'USA'=1,'Other'=2)
#' )
base_match <- function(x, ..., as_factor = TRUE, string_for_na = '') {
  
  # define the codebook
  codebook <- list(...)
  codebook <- unlist(codebook)
  
  # define the new vector
  new_vector <- factor(x, codebook, names(codebook))
  
  # optionally convert the vector to a character object
  if(!as_factor) {
    new_vector <- as.character(new_vector)
    new_vector[is.na(new_vector)] <- string_for_na
  }

  # return the object
  new_vector

}

#' Tables variables
#'
#' Creates a table for a variable, mimicking `count()` from 'dplyr'. ET stands for exploratory table or easy table.
#' @param data the data.frame
#' @param variable_name the variable name
#'
#' @returns a data frame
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
#' 
#' # examine variable, with native piping
#' nhanes_mini |> et(country)
#' 
#' # examine variable, with dollar-sign notation
#' et(nhanes_mini$country)
et <- function(data, variable_name) {

  # define the table
  if(is.data.frame(data)) {
    variable_string <- deparse(substitute(variable_name))
    tt <- table(data[, variable_string], useNA = 'always')
  } else {
    tt <- table(data, useNA = 'always')
    variable_string <- gsub('^.+\\$', '', deparse(substitute(data)))
  }

  # put table in a data frame
  tt <- data.frame(value = names(tt), n = as.numeric(tt))

  # rename first column
  names(tt)[1] <- variable_string

  # return table
  tt

}

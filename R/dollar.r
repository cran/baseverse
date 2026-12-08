#' Selects a portion of a data object using dollar-sign selection
#'
#' A wrapper function for dollar-sign notation.
#' @param data the data object
#' @param variable_name the variable name or element name
#'
#' @returns a portion of the data 
#' @export
#'
#' @examples
#' # load data
#' data(nhanes_mini)
#' 
#' # summarize lbxtc
#' nhanes_mini |> dollar(lbxtc) |> summary()
#' 
#' # obtain confidence interval for bpxosy1
#' nhanes_mini |> p_t.test(bpxosy1,data=_) |> dollar(conf.int)
dollar<-function(data, variable_name) {

  variable_string <- deparse(substitute(variable_name))
  if(is.null(dim(data))) {
    data |> (\(x) x[[variable_string]])()
  } else {
    if(length(dim(data))==1) {
      data |> (\(x) x[variable_string])()  
    }
    if(length(dim(data))==2) {
      data |> (\(x) x[, variable_string])()  
    }
  }

}

#' Finds summary measures by group
#'
#' A base-R approximation of `group_by() |> summarize()` from 'dplyr'. 
#' 
#' @param data the data object
#' @param by the grouping variable
#' @param ... the desired summary measures, in a `name=f(y)` format, where `name` is the desired name in the summary data frame, `f()` is the summary function, and `y` is the variable of interest
#'
#' @aliases by_summarise
#' @usage
#' by_summarize(data,by,...)
#' by_summarise(data,by,...)
#' 
#' @returns a summary data frame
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
#' # define cholesterol
#' nhanes_mini<-nhanes_mini |>
#'   transform(
#'     cholesterol=base_when(
#'       'Desirable' = (lbxtc<200),
#'       'Borderline high' = (lbxtc>=200)&(lbxtc<240),
#'       'High' = (lbxtc>=240)
#'     )
#'   )
#'
#' # find mean levels of blood pressure by country of birth
#' nhanes_mini |>
#'   by_summarize(
#'     country,
#'     mean_systolic = mean(bpxosy1, na.rm = TRUE),
#'     mean_diastolic = mean(bpxodi1, na.rm = TRUE)
#'   )
#'
#' # find percent with high cholesterol by country of birth
#' nhanes_mini |>
#'   by_summarize(
#'     country,
#'     percent_high_cholesterol = percent(cholesterol, 'High')
#'   )
by_summarize <- function(data, by, ...) {
  
  # freeze evaluation of by
  by_expression <- substitute(by)
  
  # evaluate by in a new environment
  by_variable <- eval(substitute(by), data, parent.frame())
  
  # evaluate the dot arguments
  dots <- eval(substitute(alist(...)))
  
  # obtain the summaries
  summaries <- lapply(names(dots), function(summary_name) {
    
    # define the current expression
    this <- dots[[summary_name]]
    
    # define the function call
    function_call <- this
    
    # evaluate the variable in the new environment
    y_variable <- eval(this[[2]], data, parent.frame())
    
    # obtain the summary
    summary <- stats::aggregate(
      y_variable,
      by = list(by_variable),
      FUN = function(y_subset) {
        function_call[[2]] <- y_subset
        eval(function_call)
      }
    )
    
    # rename variables
    names(summary) <- c(deparse(by_expression), summary_name)
    
    # return summary
    summary
    
  })
  
  # merge results
  by_variable_string <- deparse(by_expression)
  Reduce(
    function(x, y) { merge(x, y, by = by_variable_string) }, 
    summaries
  )
  
}
by_summarise<-by_summarize
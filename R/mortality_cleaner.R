#' @title mortality data cleaning
#' @description a function that converts a data set into long format and performs data cleaning
#' @param data name of dataset
#' @param var_name new name of mortality variable
#' @returns data
#' @author Ever Hughes
#' @examples
#' mortality_cleaner(mortality_data, "matmor")
#' @importFrom dplyr mutate
#' @importFrom dplyr select
#' @importFrom dplyr %>%
#' @export

mortality_cleaner = function(data, var_name){
  #data = read_csv(paste0("data/", x, ".csv"))
  #data = read_csv(x)
  #data = read_csv(here::here(("data" ,x)))
  data = data %>% dplyr::select(-indicator) %>%
    pivot_longer(cols=c(3:22), names_to=c("year"), values_to=var_name ) %>%
    mutate(year = as.numeric(substr(year, 2,5))) #%>%
    #rename({{var_name}} = last_col())
    #rename_with(~paste0(substr(x, 1, 3), "mor"), last_col())
  data
}


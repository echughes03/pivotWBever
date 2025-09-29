#' @title mortality data cleaning
#' @description a function that converts a data set into long format and performs data cleaning
#' @param data name of dataset
#' @returns data
#' @author Ever Hughes
#' @examples
#' mortality_cleaner(mortality_data)
#' @importFrom dplyr mutate
#' @importFrom dplyr select
#' @importFrom dplyr %>%
#' @export

mortality_cleaner = function(data){
  #data = read_csv(paste0("data/", x, ".csv"))
  #data = read_csv(x)
  #data = read_csv(here::here(("data" ,x)))
  data = data %>% select(-indicator) %>%
    pivot_longer(cols=c(3:22), names_to=c("year") ) %>%
    mutate(year = as.numeric(substr(year, 2,5))) #%>%
    #rename_with(~paste0(substr(x, 1, 3), "mor"), last_col())
  data
}


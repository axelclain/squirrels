#' Sauvegarde d'un df en csv
#'
#' @param df df a exporter
#' @param path chemin de sortie
#' @importFrom tools file_ext
#' @importFrom readr write_csv2
#' @return le chemin de sortie
#'
#' @export
save_as_csv <- function(df, path){

  if(isFALSE(is.data.frame(df))){
    stop("Le parametre df n'est pas un dataframe")
  }

  if(file_ext(x = path)!="csv"){
    stop("Le parametre path n'est pas un fichier csv")
  }

  if(isFALSE(dir.exists(dirname(path)))){
    stop("Le dossier n'existe pas")
  }

  write_csv2(df, file = path)

  return(path)

}

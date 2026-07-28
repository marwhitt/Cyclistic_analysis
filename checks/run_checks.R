#!/usr/bin/env Rscript
dir.create("checks", showWarnings=FALSE)
dir.create("checks/output", showWarnings=FALSE)

pkgs <- c("rmarkdown","spelling","httr","xml2","stringr")
to_install <- pkgs[!pkgs %in% installed.packages()[,"Package"]]
if(length(to_install)) {
  install.packages(to_install, repos="https://cloud.r-project.org")
}

render_ok <- FALSE
try({
  rmarkdown::render("analysis/cycling_report_final.Rmd", output_dir = "checks/output", envir = new.env())
  render_ok <- TRUE
}, silent=TRUE)

sp_res <- data.frame()
try({
  sp_res <- spelling::spell_check_files(c("README.md","analysis/cycling_report_final.Rmd"))
}, silent=TRUE)
write.table(sp_res, file="checks/spelling.txt", row.names=FALSE, quote=FALSE, sep="\t")

files_to_scan <- c("README.md", list.files("checks/output", pattern="\\.html$", full.names=TRUE))
extract_urls <- function(text) {
  txt <- paste(text, collapse="\n")
  m <- stringr::str_extract_all(txt, "https?://[^)\\]\]\s'\"<>]+")[[1]]
  unique(m)
}
urls <- unique(unlist(lapply(files_to_scan, function(f) extract_urls(readLines(f, warn=FALSE)))))
links_df <- data.frame(url=character(), status=integer(), reason=character(), stringsAsFactors=FALSE)
if(length(urls)>0) {
  links_df <- data.frame(url=urls, status=NA_integer_, reason=NA_character_, stringsAsFactors=FALSE)
  for(i in seq_along(urls)) {
    url <- urls[i]
    tryCatch({
      r <- httr::HEAD(url, httr::timeout(10))
      links_df$status[i] <- httr::status_code(r)
    }, error=function(e){
      links_df$status[i] <- NA
      links_df$reason[i] <- conditionMessage(e)
    })
  }
}
write.csv(links_df, file="checks/links.csv", row.names=FALSE)

report <- c(
  paste0("render_ok: ", render_ok),
  paste0("spelling_issues: ", ifelse(file.exists("checks/spelling.txt") && file.info("checks/spelling.txt")$size>0, nrow(read.table("checks/spelling.txt", header=TRUE, sep="\t", quote="", fill=TRUE)), 0)),
  paste0("links_checked: ", nrow(links_df)),
  paste0("bad_links: ", sum(is.na(links_df$status) | (links_df$status>=400), na.rm=TRUE))
)
writeLines(report, "checks/report.txt")

cat(paste(report, collapse="\n"), "\n")

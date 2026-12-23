# Compares the tables an archive has just written with the tables in its release.
#
#   Rscript --vanilla compare.R clear <paths> <not_run>    before the run: deletes the released copies
#   Rscript --vanilla compare.R check <paths> <not_run> <simulated>
#                                                          after the run: compares the new files
#
# Run from the archive's root. <paths> and <not_run> are space-separated git path patterns;
# <simulated> names CSV columns that hold bootstrap results.
# Files in <not_run> need inputs that cannot be downloaded without an account; they are left alone.
# Deleting first means a table that a step silently skips counts as missing, not as reproduced.
# Text must match exactly. Numbers may differ by a relative 1e-6, because processors and
# maths libraries round the last digits differently.

tolerance <- 1e-6
args <- commandArgs(trailingOnly = TRUE)
action <- args[1]
patterns <- function(x) if (is.na(x)) character() else strsplit(trimws(x), " +")[[1]]
git <- function(...) system2("git", c("-c", "core.quotepath=off", ...), stdout = TRUE)
tracked <- function(p) if (length(p)) git("ls-files", "--", shQuote(p)) else character()

files <- setdiff(tracked(patterns(args[2])), tracked(patterns(args[3])))
files <- files[grepl("[.](tex|csv|txt)$", files)]
if (!length(files)) stop("no tables match ", args[2])

if (action == "clear") {
  invisible(file.remove(files))
  cat("Removed", length(files), "released tables before the run\n")
  quit(status = 0)
}

number <- "(?<![A-Za-z0-9.])-?[0-9]+(?:[.][0-9]+)?(?:[eE][+-]?[0-9]+)?"
tidy <- function(x) {
  x <- sub("\r$", "", x)
  x[!grepl("^% Date and time", x)] # stargazer writes the time of the run
}
simulated <- patterns(args[4])
# Columns from a bootstrap whose random draws differ between systems: the values must be
# numbers (or empty where the release is empty), but they are not compared.
mask <- function(x, file) {
  if (!length(simulated) || !grepl("[.]csv$", file)) return(x)
  d <- read.csv(text = x, colClasses = "character", check.names = FALSE, na.strings = character())
  for (column in intersect(simulated, names(d))) {
    is_number <- !is.na(suppressWarnings(as.numeric(d[[column]])))
    d[[column]][is_number] <- "simulated"
  }
  c(paste(names(d), collapse = ","), do.call(paste, c(unname(d), sep = ",")))
}
compare <- function(file) {
  if (!file.exists(file)) return("MISSING: the run did not write it")
  old <- mask(tidy(git("show", shQuote(paste0("HEAD:", file)))), file)
  new <- mask(tidy(readLines(file, warn = FALSE)), file)
  if (identical(old, new)) return("same")
  if (length(old) != length(new)) {
    return(sprintf("DIFFERENT: %d lines, release has %d", length(new), length(old)))
  }
  at <- which(old != new)
  numbers <- function(x) regmatches(x, gregexpr(number, x, perl = TRUE))
  words <- function(x) gsub(number, "#", x, perl = TRUE)
  show <- function(i) {
    sprintf("line %d\n    release: %s\n    new:     %s", i, substr(old[i], 1, 200), substr(new[i], 1, 200))
  }
  text <- at[words(old[at]) != words(new[at])]
  if (length(text)) return(sprintf("DIFFERENT: text on %d lines, first %s", length(text), show(text[1])))
  gap <- mapply(function(a, b) {
    a <- as.numeric(a)
    b <- as.numeric(b)
    max(0, abs(a - b) / pmax(abs(a), abs(b), 1e-6))
  }, numbers(old[at]), numbers(new[at]))
  if (max(gap) <= tolerance) return(sprintf("same numbers, largest relative difference %.1e", max(gap)))
  sprintf("DIFFERENT: numbers on %d lines, largest relative difference %.1e, %s",
          sum(gap > tolerance), max(gap), show(at[which.max(gap)]))
}

result <- vapply(files, compare, "")
cat(sprintf("%s: %s\n", files, result), sep = "")
bad <- grepl("^(MISSING|DIFFERENT)", result)
cat(sprintf("\n%d of %d tables match the release\n", sum(!bad), length(files)))
quit(status = as.integer(any(bad)))

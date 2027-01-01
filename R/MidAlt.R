# Class Genome

setClass(
  "Genome",
  slots = list(name   = "character",
    nCh    = "numeric",   # total number of chromosomes
    nProt  = "numeric"    # total number of proteins
  )
)

# Method avgProteinPerCh

setGeneric("avgProteinPerCh",function(object) standardGeneric("avgProteinPerCh"))

setMethod("avgProteinPerCh","Genome",
  function(object) {
    if (object@nCh == 0) return(NA_integer_)
    round(object@nProt / object@nCh)
  }
)

# In your working directory
setwd("F:\\Prog_for_BioInfo__R")

# install.packages("devtools")
devtools::create("GenomePkg")

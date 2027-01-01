\name{avgProteinPerCh}
\alias{avgProteinPerCh}
%- Also NEED an '\alias' for EACH other topic documented here.
\title{avgProteinPerCh}
\description{
Method avgProteinPerCh for the Genome class that computes and returns the
average number of proteins per chromosome, rounded to the nearest integer.
}
\usage{
avgProteinPerCh(x)
}
%- maybe also 'usage' for other objects documented here.
\arguments{
  \item{x}{
%%     ~~Describe \code{x} here~~
}
}
\details{
%%  ~~ If necessary, more details than the description above ~~
}
\value{
%%  ~Describe the value returned
%%  If it is a LIST, use
%%  \item{comp1 }{Description of 'comp1'}
%%  \item{comp2 }{Description of 'comp2'}
%% ...
}
\references{
%% ~put references to the literature/web site here ~
}
\author{
Rumaysa
}
\note{
%%  ~~further notes~~
}

%% ~Make other sections like Warning with \section{Warning }{....} ~

\seealso{
%% ~~objects to See Also as \code{\link{help}}, ~~~
}
\examples{
setClass("Genome", slots = list(name = "character", nCh = "numeric", nProt = "numeric"))

samp = new("Genome", name = "Human", nCh = 23, nProt = 20000)

avgProteinPerCh(samp)

## The function is currently defined as
avgProteinPerCh = function (x){

  if(x@nCh== 0)
    return(NA_integer_)

  return(round(x@nProt / x@nCh))
  }
}
% Add one or more standard keywords, see file 'KEYWORDS' in the
% R documentation directory (show via RShowDoc("KEYWORDS")):
% \keyword{ ~kwd1 }
% \keyword{ ~kwd2 }
% Use only one keyword per line.
% For non-standard keywords, use \concept instead of \keyword:
% \concept{ ~cpt1 }
% \concept{ ~cpt2 }
% Use only one concept per line.

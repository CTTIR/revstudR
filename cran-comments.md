## Submission

This is a new submission: revstudR 0.1.0.

## Test environment

Ubuntu 26.04.1 LTS (x86_64), R 4.6.2, 17 December 2026:
full `R CMD build` and `R CMD check --as-cran`, including examples,
archive/core/transport tests, vignette rebuilding and PDF/HTML manuals,
with `NOT_CRAN` unset.

## R CMD check results

0 errors | 0 warnings | 1 note

* checking CRAN incoming feasibility ... NOTE

  New submission.

  Optional companion package themakR is declared in Suggests and available
  from the declared Additional_repositories location
  <https://cttir.r-universe.dev>. Its availability check passes.

The source archive excludes website-only assets. Five API usage signatures
were reflowed without changing their parsed arguments; the PDF line-width
check and both manual formats pass.

## Notes

The package provides a client and optional native Shiny workbench for an
independently operated compatible Review Studio service. Loading the package
and using its offline example require no live service. Live workflows need
an explicitly supplied service address and personal token; the package does
not supply or start that service during its checks.

No CRAN reverse dependencies were found, including Suggests and Enhances.

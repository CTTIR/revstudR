# revstudR 0.1.0

* Aligned the hex logo colours with scimapR, replaced the favicons that still
  carried the former package name and added the logo to the vignettes.

* Exclude website-only assets from the source archive and retain complete
  API signatures in the PDF manual.

* Renamed the package from reviewStudioR to revstudR, in line with the CTTIR
  package naming convention. Function names, the API and the Review Studio
  service contract are unchanged; replace `library(reviewStudioR)` and
  `reviewStudioR::` with `library(revstudR)` and `revstudR::`.

# reviewStudioR 0.0.0.9001

* Enforced response limits during streaming, including chunked and compressed responses.
* Preserved files created concurrently when downloads use overwrite = FALSE.
* Rejected ambiguous or incomplete release manifests and bounded archive size/member counts.
* Constructed large typed report projections without repeated data-frame growth.
* Required httr2 1.2.0 for its streaming connection API.

# reviewStudioR 0.0.0.9000

* Added authenticated, revision-aware access to all public Review Studio routes.
* Added typed project/report snapshots and lossless role-filtered payloads.
* Added native Shiny modules for protocols, searching, screening, discovery, document evidence, synthesis and reporting.
* Added classical/recursive graph replays and installed-client, worker and multi-session browser verification.
* Added explicit computational-demonstration process metadata.

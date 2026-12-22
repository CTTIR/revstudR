args <- commandArgs(trailingOnly = TRUE)
if (length(args) != 1L) stop("Supply an output directory.")
script <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
branding <- dirname(normalizePath(script, mustWork = TRUE))
Sys.setenv(CTTIR_FONTCONFIG = "off")
source(file.path(branding, "R", "cttir_hex.R"))
output <- args[1L]
dir.create(output, recursive = TRUE, showWarnings = FALSE)
for (mode in c("light", "dark", "mono")) {
  name <- if (mode == "light") "logo" else paste0("logo-", mode)
  d <- cttir_dimensions("lockup")
  draw <- function() cttir_draw("revstudR", "evidence", mode, "lockup")
  cttir_device(function() grDevices::svg(file.path(output,paste0(name,".svg")), width=d$width,height=d$height,bg="transparent"),draw)
  cttir_device(function() grDevices::png(file.path(output,paste0(name,".png")),width=1200,height=1386,res=200,bg="transparent",type="cairo"),draw)
}

# Compact, artwork-only icons on the dark surface, as in the other CTTIR packages.
icons <- file.path(output, "favicon")
dir.create(icons, showWarnings = FALSE)
d <- cttir_dimensions("hex")
cttir_device(function() grDevices::svg(file.path(icons,"favicon.svg"), width=d$width,height=d$height,bg="transparent"),
  function() cttir_draw("revstudR", "evidence", "dark", "hex"))
draw_icon <- function(path, px) {
  cttir_device(function() grDevices::png(path,width=px,height=px,res=px/6,bg="transparent",type="cairo",antialias="gray"),
    function() {
      grid::grid.newpage()
      grid::pushViewport(grid::viewport(width=sqrt(3)/2,height=1))
      cttir_draw("revstudR", "evidence", "dark", "hex", small=TRUE, newpage=FALSE)
      grid::popViewport()
    })
}
draw_icon(file.path(icons,"favicon-96x96.png"), 96L)
draw_icon(file.path(icons,"apple-touch-icon.png"), 180L)
draw_icon(file.path(icons,"web-app-manifest-192x192.png"), 192L)
draw_icon(file.path(icons,"web-app-manifest-512x512.png"), 512L)

# ICO container holding PNG images.
sizes <- c(16L, 32L, 48L)
images <- lapply(sizes, function(px) {
  path <- tempfile(fileext=".png")
  on.exit(unlink(path))
  draw_icon(path, px)
  readBin(path, "raw", n=file.info(path)$size)
})
con <- file(file.path(icons,"favicon.ico"), "wb")
writeBin(c(0L, 1L, length(images)), con, size=2L, endian="little")
offset <- 6L + 16L * length(images)
for (i in seq_along(images)) {
  writeBin(as.raw(c(sizes[i], sizes[i], 0, 0)), con)
  writeBin(c(1L, 32L), con, size=2L, endian="little")
  writeBin(c(length(images[[i]]), offset), con, size=4L, endian="little")
  offset <- offset + length(images[[i]])
}
for (image in images) writeBin(image, con)
close(con)

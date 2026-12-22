# Original evidence-discovery motif: three source documents and a return path.
# Tones follow scimapR: accent connectors, alternating paper and pale panels.
cttir_motif <- function(name, s, small = FALSE) {
  g <- cttir_primitives(s, small)
  pages <- list(c(.22,.62), c(.72,.62), c(.48,.27))
  for (i in seq_along(pages)) {
    xy <- pages[[i]]
    g$B(xy[1],xy[2],.24,.30,if(i%%2)s$paper else s$light,r=.025,shadow=TRUE)
    for (dy in c(-.055,0,.055)) g$L(xy[1]+c(-.065,.065),rep(xy[2]+dy,2),s$deep,if(small)4 else 3)
  }
  g$L(c(.35,.59),c(.62,.62),s$mid,if(small)7 else 5)
  g$P(c(.59,.53,.53),c(.62,.66,.58),s$mid)
  g$L(c(.66,.54),c(.43,.34),s$mid,if(small)7 else 5)
  g$P(c(.54,.62,.58),c(.34,.36,.41),s$mid)
  g$L(c(.35,.21,.21),c(.27,.33,.41),s$mid,if(small)7 else 5)
  g$P(c(.21,.17,.25),c(.46,.40,.40),s$mid)
}

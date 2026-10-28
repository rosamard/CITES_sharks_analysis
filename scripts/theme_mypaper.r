# Final color palette for your models
mypaper_palette <- c(
  "Trade" = "#49C1ADFF",       # my_palette[7]
  "Production" = "#2B1C35FF",  # my_palette[2]
  "Consumption" = "#357BA2FF"  # my_palette[5]
)
library(ggplot2)
library(ggpubr)

theme_mypaper <- function(base_size = 12, base_family = "") {
  theme_pubclean(base_size = base_size, base_family = base_family) %+replace%
    theme(
      # Axis lines
      #axis.line = element_line(color = "black", size = 0.4),
      #axis.ticks = element_line(color = "black", size = 0.25),
      
      # Text
      axis.text = element_text(size = base_size),
      axis.title = element_text(size = base_size + 1),
      strip.text = element_text(size = base_size),
      legend.title = element_text(size = base_size),
      legend.text = element_text(size = base_size - 1),
      plot.title = element_text(size = base_size + 2, hjust = 0),
      plot.subtitle = element_text(size = base_size),
      plot.caption = element_text(size = base_size - 1, color = "gray30"),
      
      # Panel and grid
      panel.grid.major = element_blank(),
      panel.grid.minor = element_blank(),
      panel.border = element_blank(),
      panel.background = element_blank(),
      plot.background = element_blank(),
      
      # Facet strips
      strip.background = element_blank(),
      
      # Legend
      legend.position = "bottom"
    )
}

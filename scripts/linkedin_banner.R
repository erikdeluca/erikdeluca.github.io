library(ggplot2)
library(svglite)

generate_linkedin_bg <- function(mode = c("light", "dark"), outfile = NULL) {
  mode <- match.arg(mode)

  bg_col <- if (mode == "light") "#FAF9F8" else "#1C191B"
  grid_col <- if (mode == "light") "#E2DDE0" else "#2F2A2D"
  c_plum <- if (mode == "light") "#6B3E54" else "#A66E88"
  c_slate <- if (mode == "light") "#2F6B7E" else "#8AB0BC"
  c_sage <- if (mode == "light") "#4A7856" else "#7AA685"
  alpha_f <- if (mode == "light") 0.14 else 0.18

  # Griglia X sbilanciata a sinistra per lasciare aria ai testi sulla destra
  x <- seq(-4.5, 11.5, length.out = 1400)
  df <- rbind(
    data.frame(
      x = x,
      y = dnorm(x, mean = -1.1, sd = 1.35) * 1.15,
      grp = "sage"
    ),
    data.frame(x = x, y = dnorm(x, mean = 0.7, sd = 1.10) * 1.00, grp = "plum"),
    data.frame(x = x, y = dnorm(x, mean = 2.3, sd = 1.55) * 0.90, grp = "slate")
  )

  # Osservazioni riproducibili per il rug editoriale alla base
  set.seed(1)
  rug_df <- data.frame(
    x = c(rnorm(35, -1.1, 1.2), rnorm(45, 0.7, 1.0), rnorm(30, 2.3, 1.4)),
    grp = c(rep("sage", 35), rep("plum", 45), rep("slate", 30))
  )

  cols <- c(plum = c_plum, slate = c_slate, sage = c_sage)

  p <- ggplot(df, aes(x = x, y = y, color = grp, fill = grp)) +
    geom_hline(
      yintercept = c(0.12, 0.24, 0.36),
      color = grid_col,
      linewidth = 0.35
    ) +
    geom_area(position = "identity", alpha = alpha_f, linewidth = 0) +
    geom_line(linewidth = 0.95, lineend = "round") +
    geom_rug(
      data = rug_df,
      aes(x = x, color = grp),
      inherit.aes = FALSE,
      sides = "b",
      alpha = 0.55,
      length = unit(0.035, "npc"),
      linewidth = 0.45
    ) +
    scale_color_manual(values = cols) +
    scale_fill_manual(values = cols) +
    coord_cartesian(xlim = c(-4.2, 11.2), ylim = c(0, 0.44), expand = FALSE) +
    theme_void() +
    theme(
      legend.position = "none",
      plot.background = element_rect(fill = bg_col, color = NA),
      panel.background = element_rect(fill = bg_col, color = NA),
      plot.margin = margin(0, 0, 0, 0)
    )

  if (is.null(outfile)) {
    outfile <- glue::glue("linkedin_bg_{mode}.svg")
  }

  svglite::svglite(outfile, width = 11, height = 2.75)
  print(p)
  dev.off()
  message("Generato: ", outfile)
}

generate_linkedin_bg("light", "assets/linkedin/linkedin_bg_light.svg")
generate_linkedin_bg("dark", "assets/linkedin/linkedin_bg_dark.svg")

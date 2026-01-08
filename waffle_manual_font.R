library(ggplot2)
library(waffle)
library(showtext)

# 1. LINK THE FONT MANUALLY
# Replace the path below with the one you found in Finder
font_add(family = "FA-Solid", 
         regular = "/Users/sunmqtp2/Library/Fonts/Font Awesome 5 Free-Solid-900.otf")

showtext_auto()

# 2. PREPARE THE DATA (Dividing by 10 so 1 icon = 10 people)
data <- data.frame(
  category = factor(c("mEOAD", "EOAD", "LOAD"), levels = c("mEOAD", "EOAD", "LOAD")),
  count = c(100, 400, 4500) / 10 
)

# 3. CREATE THE PLOT
ggplot(data, aes(label = category, values = count, color = category)) +
  geom_pictogram(n_rows = 10, size = 4, family = "FA-Solid", flip = TRUE) +
  scale_label_pictogram(
    name = NULL,
    values = "user" # This tells R to use the person icon
  ) +
  scale_color_manual(
    name = NULL,
    values = c("#ff0000", "#ffa500", "#0000ff"),
    labels = c("mEOAD (n=10)", "EOAD (n=40)", "LOAD (n=450)")
  ) +
  coord_equal() +
  theme_minimal() +
  theme(legend.position = "bottom") +
  theme_enhance_waffle()




## ===================

# Adjust n_rows to make it shorter/wider
# With 500 total units, n_rows = 5 creates 100 columns
# With 500 total units, n_rows = 10 creates 50 columns

p <- ggplot(data, aes(label = category, values = count, color = category)) +
  geom_pictogram(
    n_rows = 8,            # Lower number = wider plot
    size = 4,              # Increase this if icons look too small
    family = "FA-Solid", 
    aes(colour = category)
  ) +
  scale_label_pictogram(
    name = NULL,
    values = "user" 
  ) +
  scale_color_manual(
    name = NULL,
    values = c("#ff0000", "#ffa500", "#0000ff"),
    labels = c("mEOAD (n=100)", "EOAD (n=400)", "LOAD (n=4500)")
  ) +
  coord_equal() + 
  theme_minimal() +
  theme(
    legend.position = "bottom",
    panel.grid = element_blank(),
    axis.text = element_blank(),
    axis.title = element_blank()
  )

# Preview the plot
print(p)
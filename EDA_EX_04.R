# Print details
print("SHOBIKA.K")
print("23BAD113")

# Load library
library(ggplot2)

# Load dataset
traffic_data <- read.csv("/content/4.traffic_accidents (1).csv")

# Create visualization
ggplot(traffic_data, aes(
  x = Location,
  y = Vehicles_Involved,
  color = Severity,
  size = Casualties,
  shape = Accident_Type
)) +
  geom_point(alpha = 0.7) +
  scale_color_manual(
    values = c("Minor" = "yellow",
               "Major" = "orange",
               "Fatal" = "red")
  ) +
  labs(
    title = "Traffic Accident Risk Visualization",
    x = "Location",
    y = "Vehicles Involved",
    color = "Severity",
    size = "Casualties",
    shape = "Accident Type"
  ) +
  theme_minimal()

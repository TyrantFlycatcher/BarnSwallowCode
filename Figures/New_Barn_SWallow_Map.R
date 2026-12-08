


# This script generates an abundance map for Barn Swallows during the
# breeding season

library(tidyverse)
library(terra)
library(tidyterra)
library(sf)
library(rnaturalearth)
library(ebirdst)

# set download key
set_ebirdst_access_key("imi76tgvrguk")


# --------


#Plot2: add Mar Chiquita Nests 1980



mar.chiquita <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/MarChiquita.csv")

all_nests <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/all_nests.csv")

wintering <- read.csv("~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/winteringHiruAregentina.csv")

#par(mfrow=c(1,2))


# ---------------------------
# DOWNLOAD BARN SWALLOW DATA
# ---------------------------

ebirdst_download_status(
  "Barn Swallow",
  download_occurrence = TRUE
)

# ---------------------------
# LOAD BARN SWALLOW OCCURRENCE RASTER
# ---------------------------

BarnSwallowOccurrence <- load_raster(
  "Barn Swallow",
  product = "occurrence",
  resolution = "27km",
  period = "seasonal"
)

# ---------------------------
# SEPARATE BREEDING AND WINTERING RANGES
# ---------------------------

BarnSwallowBreed <- BarnSwallowOccurrence$breeding
BarnSwallowBreed[BarnSwallowBreed < 0.01] <- NA

BarnSwallowWinter <- BarnSwallowOccurrence$nonbreeding
BarnSwallowWinter[BarnSwallowWinter < 0.01] <- NA

# ---------------------------
# PROJECT RASTERS TO LONGITUDE/LATITUDE
# ---------------------------

BarnSwallowBreed_ll <- terra::project(
  BarnSwallowBreed,
  "EPSG:4326",
  method = "bilinear"
)

BarnSwallowWinter_ll <- terra::project(
  BarnSwallowWinter,
  "EPSG:4326",
  method = "bilinear"
)

# ---------------------------
# CONVERT RASTERS TO DATAFRAMES FOR GGPLOT
# ---------------------------

breed_df <- as.data.frame(
  BarnSwallowBreed_ll,
  xy = TRUE,
  na.rm = TRUE
)

winter_df <- as.data.frame(
  BarnSwallowWinter_ll,
  xy = TRUE,
  na.rm = TRUE
)

# ---------------------------
# RENAME OCCURRENCE COLUMNS
# ---------------------------

names(breed_df)[3] <- "occurrence"
names(winter_df)[3] <- "occurrence"

# ---------------------------
# LOAD COASTLINE OUTLINES
# ---------------------------

land <- rnaturalearth::ne_coastline(
  scale = "medium",
  returnclass = "sf"
)

# ---------------------------
# LOAD NEST DATA
# ---------------------------

mar.chiquita <- read.csv(
  "~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/MarChiquita.csv"
)

all_nests <- read.csv(
  "~/Library/CloudStorage/GoogleDrive-valentinagb@vt.edu/My Drive/swallow_manuscript/Map/all_nests.csv"
)

# ---------------------------
# MAKE MAP
# ---------------------------

ggplot() +

  # Wintering range
  geom_raster(
    data = winter_df,
    aes(
      x = x,
      y = y,
      fill = occurrence
    )
  ) +

  scale_fill_gradient(
    low = "lightblue",
    high = "deepskyblue3",
    name = "Wintering\noccurrence",
    na.value = NA
  ) +

  ggnewscale::new_scale_fill() +

  # Breeding range
  geom_raster(
    data = breed_df,
    aes(
      x = x,
      y = y,
      fill = occurrence
    )
  ) +

  scale_fill_gradient(
    low = "mistyrose",
    high = "firebrick2",
    name = "Breeding\noccurrence",
    na.value = NA
  ) +

  # Coastline outlines
  geom_sf(
    data = land,
    color = "black",
    linewidth = 0.3
  ) +

  # Global extent
  coord_sf(
    xlim = c(-180, 180),
    ylim = c(-90, 90),
    expand = FALSE
  ) +

  # Clean theme
  theme_void() +

  theme(
    panel.background = element_rect(
      fill = "white",
      color = NA
    ),
    plot.background = element_rect(
      fill = "white",
      color = NA
    )
  ) +  # All nest locations
  geom_point(
    data = all_nests,
    aes(
      x = lon,
      y = lat
    ),
    shape = 21,
    color = "white",
    fill = "indianred",
    alpha=1,
    size = 2.8
  ) +

  # Mar Chiquita
  geom_point(
    data = mar.chiquita,
    aes(
      x = lon,
      y = lat
    ),
    shape = 21,
    color = "white",
    fill = "indianred", 
    alpha=1,
    size = 3
  ) 




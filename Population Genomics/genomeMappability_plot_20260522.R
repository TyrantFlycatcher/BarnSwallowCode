# This script plots the genome mapability along with Fst for Barn Swallows
# Jeremy Summers
# May 2026


library(tidyverse)
library(patchwork)


# read in mapping quality data
BarnSwallowFiles <- list.files("data/genome_mapability/barn_swallow/")
BarnSwallowIDs <- gsub("_mapping_quality_across_reference.txt", "",
                       BarnSwallowFiles)

BarnSwallowMapQuality <- lapply(1:length(BarnSwallowFiles),
                                function(x)
                                  read_table(paste0("data/genome_mapability/barn_swallow/",
                                                    BarnSwallowFiles[x]),
                                             skip = 1,
                                             col_names = FALSE) %>%
                                  mutate(IndID = BarnSwallowIDs[x])) %>%
  {do.call("bind_rows", .)}

colnames(BarnSwallowMapQuality)[1:2] <- c("position", "quality")

# load Fst
BSFst <- read_tsv("data/slidingwindow_fst_arg_na12x_10kb.tsv")

# adjust positions to be continuous with chromosomes
BSFst.lengths <- group_by(BSFst, chr) %>%
  summarize(maxmidPos = max(midPos)) %>%
  mutate(cumSumPos = c(0, cumsum(maxmidPos)[1:(length(maxmidPos) - 1)]))

BSFst.adjusted <- BSFst %>%
  mutate(cumSumPos = BSFst.lengths[match(chr, BSFst.lengths$chr),]$cumSumPos,
         TotalmidPos = midPos + cumSumPos)

WholeGenomeMappingQ <- ggplot() +
  geom_line(data = BarnSwallowMapQuality, 
            aes(x = position, y = quality, 
                group = IndID), alpha = 0.5) +
  geom_line(data = BSFst.adjusted, aes(x = TotalmidPos, y = Fst*100),
            col = "gray80") +
  labs(x = "Position (bp)", y = "Mapping Quality") +
  # set y axis scale
  scale_y_continuous(breaks = seq(0, 80, 10),
                     sec.axis = sec_axis(~ (./100),
                                         name = "Fst")) +
  theme_classic() +
  theme(text = element_text(size = 20))

ggsave(file = "figures/WholeGenomeMappingQ.pdf", WholeGenomeMappingQ,
       width = 8,
       height = 4,
       units = "in")

# zoom in to chromosome 3

Chr3MappingQ <- ggplot() +
  geom_line(data = BarnSwallowMapQuality, 
            aes(x = position, y = quality, 
                group = IndID), alpha = 0.5) +
  geom_line(data = BSFst.adjusted, aes(x = TotalmidPos, y = Fst*100),
            col = "gray80") +
  labs(x = "Position (bp)", y = "Mapping Quality") +
  # set y axis scale
  scale_y_continuous(breaks = seq(0, 80, 10),
                     sec.axis = sec_axis(~ (./100),
                                         name = "Fst")) +
  lims(x = c(275048000, 391844000)) +
  theme_classic() +
  theme(text = element_text(size = 20))

ggsave(file = "figures/Chr3MappingQ.pdf", Chr3MappingQ,
       width = 8,
       height = 4,
       units = "in")

# zoom in to chromosome 6

Chr6MappingQ <- ggplot() +
  geom_line(data = BarnSwallowMapQuality, 
            aes(x = position, y = quality, 
                group = IndID), alpha = 0.5) +
  geom_line(data = BSFst.adjusted, aes(x = TotalmidPos, y = Fst*100),
            col = "gray80") +
  labs(x = "Position (bp)", y = "Mapping Quality") +
  # set y axis scale
  scale_y_continuous(breaks = seq(0, 80, 10),
                     sec.axis = sec_axis(~ (./100),
                                         name = "Fst")) +
  lims(x = c(541278000, 604531000)) +
  theme_classic() +
  theme(text = element_text(size = 20))

ggsave(file = "figures/Chr6MappingQ.pdf", Chr6MappingQ,
       width = 8,
       height = 4,
       units = "in")

MappingFull <- WholeGenomeMappingQ/(Chr3MappingQ + Chr6MappingQ) +
  plot_layout(guides = "collect", axis_titles = "collect") +
  plot_annotation(tag_levels = 'A')

ggsave(file = "figures/FullMappingQ.pdf", MappingFull,
       width = 12,
       height = 8,
       units = "in")


### Let's check coverage across the genome

BarnSwallowFiles_coverage <- list.files("data/qualimap_coverage/")
BarnSwallowIDs_coverage <- gsub("_coverage_across_reference.txt", "",
                       BarnSwallowFiles_coverage)

BarnSwallowCoverage <- lapply(1:length(BarnSwallowFiles_coverage),
                                function(x)
                                  read_table(paste0("data/qualimap_coverage/",
                                                    BarnSwallowFiles_coverage[x]),
                                             skip = 1,
                                             col_names = FALSE) %>%
                                  mutate(IndID = BarnSwallowIDs_coverage[x])) %>%
  {do.call("bind_rows", .)}

colnames(BarnSwallowCoverage)[1:2] <- c("position", "coverage")


ggplot(BarnSwallowCoverage) + 
  geom_line(aes(x = position, y = coverage, group = IndID), alpha = 0.5) + 
  lims(y = c(0, 100)) +
  geom_line(data = BSFst.adjusted, aes(x = TotalmidPos, y = Fst*100),
          col = "gray80", alpha = 0.3)

# This script adjusts the ROH measurements for the Barn Swallow populations
# to be FROH by dividing by the total mappable regions of the genome
# Jeremy Summers
# Nov, 2025

library(tidyverse)
library(RColorBrewer)
library(plyranges)
library(patchwork)

#### Calculate size of mappable regions of the genome

# load genome mappability
genome.mappability <- read_bed_graph("data/HIRU.genmap.bedgraph")

# filter for regions with mappability of 1 and remove excluded regions
mappable <- filter(genome.mappability, score == 1,
                   !seqnames %in% c("NC_053450.1",
                                    "NC_053451.1",
                                    "NC_053452.1",
                                    "NC_053453.1",
                                    "NC_053454.1",
                                    "NC_053455.1",
                                    "NC_053456.1",
                                    "NC_053457.1",
                                    "NC_053458.1",
                                    "NC_053459.1",
                                    "NC_053460.1",
                                    "NC_053461.1",
                                    "NC_053462.1",
                                    "NC_053463.1",
                                    "NC_053464.1",
                                    "NC_053465.1",
                                    "NC_053466.1",
                                    "NC_053467.1",
                                    "NC_053468.1",
                                    "NC_053469.1",
                                    "NC_053470.1",
                                    "NC_053471.1",
                                    "NC_053472.1",
                                    "NC_053473.1",
                                    "NC_053474.1",
                                    "NC_053475.1",
                                    "NC_053476.1",
                                    "NC_053477.1",
                                    "NC_053478.1",
                                    "NC_053479.1",
                                    "NC_053480.1",
                                    "NC_053481.1",
                                    "NC_053482.1",
                                    "NC_053483.1",
                                    "NC_053484.1",
                                    "NC_053485.1",
                                    "NC_053486.1",
                                    "NC_053487.1"))

# calculate length of mappable genome
mapSize <- mappable %>% width() %>% sum()

# mappable genome size is 0.909GB

#### Convert ROH to FROH

# load ROH results
rohAR <- read.table("data/Argentina_roh_sum.txt")
rohNA <- read.table("data/NorthAmerica_roh_sum.txt")

# create key for length categories
lengthCatkey <- c("A" = "<1",
                  "B" = "1-2",
                  "C" = "2-3",
                  "D" = "3-4",
                  "E" = "4-5",
                  "F" = ">5")

## combine ROH data into a data frame
rohAR_long <- rohAR %>% 
  # make individual ID a column
  rownames_to_column(var = "indID") %>%
  # shift data frame to long format
  select(indID, pop, A, B, C, D, E, F) %>%
  pivot_longer(-c(indID, pop),
               names_to = "lengthCat") %>%
  # convert length categories to proper labels
  mutate(length = lengthCatkey[lengthCat])

rohNA_long <- rohNA %>% 
  # make individual ID a column
  rownames_to_column(var = "indID") %>%
  # shift data frame to long format
  select(indID, pop, A, B, C, D, E, F) %>%
  pivot_longer(-c(indID, pop),
               names_to = "lengthCat") %>%
  # convert length categories to proper labels
  mutate(length = lengthCatkey[lengthCat])

rohBoth <- bind_rows(rohAR_long, rohNA_long) %>%
  # adjust ROH values to FROH and scale ROH
  mutate(ROH = value*1e-06,
         FROH = value/mapSize,
         # order length categories
         length = factor(length,
                         levels = c("<1", "1-2", "2-3", "3-4", "4-5", ">5")),
         # remove extra string on individual ID
         indID = str_split_i(indID, "_", 1))
  
# make list of individuals to keept
indToKeep <- c("AMNH13658","AMNH18045","FMNH435580","FMNH437464","FMNH443104",
               "FMNH504132","MVZ179804","MVZ179806","MVZ191273",
               "A0079","A0082","A0089","B015543","B018070","A0081","A0088")

# create plot
both.plot <- ggplot(rohBoth %>%
                      mutate(indID = factor(indID,
                                            # order individuals
                                            # first, argentina
                                            levels = c("A0079",
                                                       "A0082",
                                                       "A0089",
                                                       "B015543",
                                                       "B018070",
                                                       "A0081",
                                                       "A0088",
                                                       # second MVZ
                                                       "MVZ179804",
                                                       "MVZ179806",
                                                       "MVZ191273",
                                                       # third FMNH
                                                       "FMNH443104",
                                                       "FMNH437464",
                                                       "FMNH435580",
                                                       "FMNH504132",
                                                       # fourth AMNH
                                                       "AMNH13658",
                                                       "AMNH18045"))),
                    aes(x = indID, y = ROH, fill = fct_rev(length))) +
  geom_col() +
  # add axis for FROH by scaling the ROH axis
  scale_y_continuous(sec.axis = sec_axis(~ (./1e-06/mapSize),
                                         name = "FROH")) +
  scale_fill_brewer(palette = "YlOrRd", direction = -1) +
  labs(y = "Summed ROH length (Mb)") +
  theme_classic() +
  theme(axis.text.x = element_text(angle = 90, vjust = 0.5, hjust = 1),
        strip.background = element_blank(),
        axis.line.x = element_blank(),
        strip.text = element_text(face = "bold"),
        axis.ticks.x = element_blank(),
        legend.position = c(0.285, 0.85),
        axis.title.x = element_blank(),
        legend.title = element_blank(),
        text = element_text(size = 19))


both.plot <- ggplot(data = rohBoth %>%
                      # re-order individuals
                      mutate(indID = factor(indID, 
                                            # order by total ROH
                                            levels = c("A0081",
                                                       "A0079",
                                                       "A0089",
                                                       "B018070",
                                                       "B015543",
                                                       "A0082",
                                                       "A0088",
                                                       "MVZ179804",
                                                       "FMNH443104",
                                                       "FMNH437464",
                                                       "AMNH13658",
                                                       "MVZ179806",
                                                       "FMNH435580",
                                                       "AMNH18045",
                                                       "MVZ191273",
                                                       "FMNH504132")),
                             pop = factor(pop, levels = c("argentina",
                                                          "northamerica"))),
                    aes(x = indID, y = ROH, 
                        fill = interaction(pop, fct_rev(length),
                                           lex.order = TRUE))) +
  geom_col() +
  # add axis for FROH by scaling the ROH axis
  scale_y_continuous(sec.axis = sec_axis(~ (./1e-06/mapSize),
                                         name = "FROH"),
                     # set limits to y axis
                     expand = c(0, 0), limits = c(0, 32.5)) +
  # set legend colors with two scales (one for Argentina
  # one for North America)
  scale_fill_manual(values = c("#BD0026", "#F03B20",
                               "#FD8D3C", "#FEB24C",
                               "#FED976", "#FFFFB2",
                               NA, NA,
                               NA, "#A6BDDB",
                               "#D0D1E6", "#F1EEF6"),
                    # remove labels for first set of colors
                    labels = c(">5", "4-5", "3-4", "2-3", "1-2", "<1",
                               "", "", "", "2-3", "1-2",
                               "<1")) +
  labs(y = "Summed ROH length (Mb)", fill = "ROH size class (Mb)",
       title = " ") +
  # add population labels
  annotate("text", label = "Argentina", x = 4, y = 30, hjust = 0.5, vjust = -0.5,
            size = 6) +
  annotate("text", label = "North America", x = 12, y = 30, hjust = 0.5, vjust = -0.5,
            size = 6) +
  geom_segment(x = 1, xend = 7, y = 30, yend = 30) +
  geom_segment(x = 8, xend = 16, y = 30, yend = 30) +
  theme_classic() +
  # split fill legend into two columns
  guides(fill = guide_legend(ncol = 2)) +
  theme(axis.text.x = element_text(angle = 90, vjust = 0.5, hjust = 1),
        strip.background = element_blank(),
        axis.line.x = element_blank(),
        strip.text = element_text(face = "bold"),
        axis.ticks.x = element_blank(),
        legend.position = c(0.46, 0.65),
        axis.title.x = element_blank(),
        legend.title = element_text(hjust = 0.5),
        text = element_text(size = 19))

# alternative fill
#scale_fill_manual(values = c("#BD0026", "#F03B20",
 #                            "#FD8D3C", "#FEB24C",
  #                           "#FED976", "#FFFFB2",
   #                          "#045A8D", "#2B8CBE",
    #                         "#74A9CF", "#A6BDDB",
     #                        "#D0D1E6", "#F1EEF6"),
      #            # remove labels for first set of colors
       #           labels = c("", "", "", "", "", "",
        #                     ">5", "4-5", "3-4", "2-3", "1-2",
         #                    "<1"))

# save plot
ggsave(file = "figures/Figure2B_FROHversion_20260116.pdf",
       both.plot,
       width = 11.896,
       height = 7.781,
       units = "in")

# get average FROH for each population
FROH_average <- group_by(rohBoth, pop, indID) %>%
  summarize(FROH_total = sum(FROH)) %>%
  summarize(FROH_mean = mean(FROH_total))
# averages are 0.180 for argentina, 0.0247 for north america
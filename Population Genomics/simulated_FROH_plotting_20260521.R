# This script plots the variation in FROH across simulated populations of
# Argentinian and North American Barn Swallows
# The goal is to demonstrate which sets of parameters (gene flow, bottleneck)
# result in similar FROH and genetic diversity as observed in reality
# Jeremy Summers
# Nov, 2025

library(tidyverse)
library(RColorBrewer)
library(patchwork)
library(openxlsx)
library(ggh4x)

# set sheet names
migNames <- c("mig_0", "mig_1e-6", "mig_1e-5", "mig_1e-4", "mig_1e-2")

# create function to read simulation excel sheets
read.simSheet <- function(popSize, mig){
  # load excel sheet
  simROH <- read.xlsx(paste0("data/simulated_ROH_results/ROH_summary_start_",
                              popSize, ".xlsx"),
                       sheet = mig,
                       startRow = 2,
                      check.names = TRUE) %>%
    # remove individual ID columns
    {select(., colnames(.)[substr(colnames(.), 1, 1) != "X"])} %>%
    rownames_to_column(var = "ind") %>%
    # fix the repeated 
    pivot_longer(-ind, names_to = c(".value", "iter"),
                 names_sep = "\\.") %>%
    # make columns numeric
    apply(2, as.numeric) %>%
    data.frame() %>%
    # fix the NA iteration
    replace_na(list(iter = 0)) %>%
    # add columns for migration rate and population size
    mutate(mig = str_split_i(mig, "_", 2) %>% as.numeric(),
           popSize = popSize)
  return(simROH)
}

# load all of the simulation results
simROH_all <- lapply(c(6, 10, 100), function(x)
  lapply(migNames, function(y)
    read.simSheet(x, y)) %>%
    bind_rows()) %>%
  bind_rows()

# convert ROH to FROH with 2e7Mb genome
simROH_all <- mutate(simROH_all,
                     FROH = TOTAL/(2e07))

# summarize FROH across iterations
FROH_summary <- group_by(simROH_all, pop, mig, popSize, iter) %>%
  summarize(FROH = mean(FROH))

# create annotation of observed results
obs_anno <- data.frame(popSize = 100,
                       facet_title = "Founder Population Size",
                       anno = c("Observed Ratio\nbetween\nNorth America\nand Argentina"),
                       y = c(7.287449))

# create plot of relative difference in FROH
FROH.dif <- filter(FROH_summary, mig %in% c(0, 1e-6, 1e-2)) %>%
  {left_join(filter(., pop == 0), filter(., pop == 1), 
             by = c("mig", "popSize", "iter"))} %>%
  mutate(FROH.ratio = FROH.y/FROH.x)

FROH.ratio.plot <- ggplot(FROH.dif %>%
                      mutate(facet_title = "Founder Population Size")) +
  stat_boxplot(geom ='errorbar',
               aes(x = as.factor(mig), y = FROH.ratio),
               linewidth = 0.25) +
  geom_boxplot(aes(x = as.factor(mig), y = FROH.ratio,
                   alpha = as.factor(mig)),
               fill = "darkorchid", size = 0.5,
               linewidth = 0.25) +
  labs(x = "Rate of Gene Flow", fill = "Population",
       y = "Ratio of Founder to Parental:\nMean FROH") +
  theme_classic() +
  geom_hline(yintercept = 7.287449, col = "gray60",
             linetype = 2, linewidth = 0.5) +
  #geom_text(data = obs_anno, aes(x = Inf, y = y, label = anno,
   #                              hjust = 0)) +
  coord_cartesian(xlim = c(1, 3), clip = "off") +
  theme(strip.background = element_blank(),
        strip.text = element_text(face = "bold"),
        text = element_text(size = 9),
        axis.text.x = element_text(size = 6, angle = 315, vjust = 0,
                                   hjust = 0),
        legend.position = "none") +
  facet_nested(. ~popSize)

# Create plot for heterozygosity and nucelotide diversity

# load observed heterozygosity
het.obs <- read.csv("data/het.csv")

# find difference in heterozygosity
group_by(het.obs, loc) %>% 
  summarize(het = mean(het))
0.00670 - 0.00609
# 0.00061
0.00609/0.00670
# 0.9089552

# load heterozygosity results
het.sims <- read_tsv("data/simulated_het.txt")

# calculate the difference between heterozygosity of
# Founder and Parental populations
# repeat for each migration rate and founder population size
het.dif <- filter(het.sims, pop == "Founder") %>%
  left_join(select(filter(het.sims, pop == "Parental"),
                   simulation_id, popSize, mig, theta_pi_Parental = theta_pi,
                   het_Parental = het), by = c("simulation_id",
                                               "popSize",
                                               "mig")) %>%
  mutate(het.dif = het_Parental - het,
         theta.dif = theta_pi_Parental - theta_pi,
         het.ratio = het/het_Parental,
         theta.ratio = theta_pi/theta_pi_Parental)

# create data frame to annotate the heterozygosity plot
het_anno <- data.frame(popSize = 100,
                       facet_title = "Founder Population Size",
                       anno = "Observed Ratio\nbetween\nNorth America\nand Argentina",
                       y = 0.9089552)

# plot difference in heterozygosity
het.dif.plot <- ggplot(het.dif %>%
         mutate(facet_title = "Founder Population Size")) +
  stat_boxplot(geom ='errorbar',
               aes(x = as.factor(mig), y = het.ratio),
               linewidth = 0.25) +
  geom_boxplot(aes(x = as.factor(mig), y = het.ratio,
                   alpha = as.factor(mig)),
               fill = "darkorchid", size = 0.5,
               linewidth = 0.25) +
  labs(x = "Rate of Gene Flow", fill = "Population",
       y = "Heterozygosity") +
  theme_classic() +
  # add indicator of  observed mean
  geom_hline(yintercept = 0.9089552, col = "gray60",
             linetype = 2, linewidth = 0.5) +
  #geom_text(data = het_anno, aes(x = Inf, y = y, label = anno,
   #                              hjust = 0), size = 2.5) +
  coord_cartesian(xlim = c(1, 3), clip = "off") +
  theme(strip.background = element_blank(),
        strip.text = element_text(face = "bold"),
        text = element_text(size = 9),
        axis.text.x = element_text(size = 6, angle = 315, vjust = 0,
                                   hjust = 0),
        legend.position = "none") +
  facet_nested(. ~ facet_title + popSize,
               scales = "free_x")

# load observed theta_pi
thetaAR <- read.table("data/ARGENTINA.thetasWindow10k.gz.pestPG", skip=1)

thetaNA <- read.table("data/NorthAmerica.thetasWindow10k.gz.pestPG", skip=1)

colnames(thetaAR)=c("region","chromosome","window_center","tW","tP","tF","tH","tL","Tajima","fuf","fud","fayh","zeng","nSites")

thetaAR$SNP=1:nrow(thetaAR)-1
thetaAR$ChrFix=as.numeric(as.factor(thetaAR$chromosome))

thetaAR$p_nsites=(thetaAR$tP/thetaAR$nSites)
thetaAR$w_nsites=(thetaAR$tW/thetaAR$nSites)
thetaAR <- na.omit(thetaAR)

colnames(thetaNA)=c("region","chromosome","window_center","tW","tP","tF","tH","tL","Tajima","fuf","fud","fayh","zeng","nSites")

thetaNA$SNP=1:nrow(thetaNA)-1
thetaNA$ChrFix=as.numeric(as.factor(thetaNA$chromosome))

thetaNA$p_nsites=(thetaNA$tP/thetaNA$nSites)
thetaNA$w_nsites=(thetaNA$tW/thetaNA$nSites)
thetaNA <- na.omit(thetaNA)

# get population mean theta_pi
mean(thetaAR$p_nsites)
# 0.007098113

sum((thetaAR$p_nsites*thetaAR$nSites))/sum(thetaAR$nSites)
# 0.007094768

mean(thetaNA$p_nsites)
# 0.007115461

sum((thetaNA$p_nsites*thetaNA$nSites))/sum(thetaNA$nSites)
# 0.007111758

0.007094768/0.007111758
# 0.997611

# create data frame to annotate the pi plot
theta_anno <- data.frame(popSize = 100,
                       facet_title = "Founder Population Size",
                       anno = "Observed Ratio\nbetween\nNorth America\nand Argentina",
                       y = 0.997611)

theta.dif.plot <- ggplot(het.dif %>%
         mutate(facet_title = "Founder Population Size")) +
  stat_boxplot(geom ='errorbar',
               aes(x = as.factor(mig), y = theta.ratio),
               linewidth = 0.25) +
  geom_boxplot(aes(x = as.factor(mig), y = theta.ratio,
                   alpha = as.factor(mig)),
               fill = "darkorchid", size = 0.5,
               linewidth = 0.25) +
  scale_alpha_discrete(guide = "none") +
  labs(x = "Rate of Gene Flow", fill = "Population",
       y = "Nucleotide Diversity (\u03C0)") +
  theme_classic() +
  # add indicator of  observed mean
  geom_hline(aes(yintercept = 0.997611, 
                 linetype = "Observed ratio\nbetween\nNorth America\nand Argentina"),
             col = "gray60",
             linewidth = 0.5) +
  scale_linetype_manual(name = "", 
                        values = 2,
                        guide = guide_legend(override.aes = list(color = c("gray60")))) +
  #geom_text(data = theta_anno, aes(x = Inf, y = y, label = anno,
   #                              hjust = 0), size = 1.5) +
  coord_cartesian(xlim = c(1, 3), clip = "off") +
  theme(strip.background = element_blank(),
        strip.text = element_text(face = "bold"),
        text = element_text(size = 9),
        axis.text.x = element_text(size = 6, angle = 315, vjust = 0,
                                   hjust = 0),
        legend.text = element_text(size = 5),
        legend.title = element_blank(),
        legend.margin = margin(0, 0, 0, 0)) +
  facet_nested(. ~ popSize,
               scales = "free_x")

dif.sim.plots <- FROH.ratio.plot + het.dif.plot + 
  free(theta.dif.plot, side = "r", type = "space") +
  plot_layout(guides = "collect", axis_titles = "collect")

ggsave("figures/Figure4_simulated_het_pi_20260106.pdf",
       dif.sim.plots, device=cairo_pdf,
       width = 6.5,
       height = 3.5,
       units = "in")

### Re-make Heterozygosity, pi, and Watterson's theta plot
# Make version of plot with all real values in one single figure

# combine theta and pi data
theta.obs <- bind_rows(thetaAR %>% mutate(pop = "Argentina"),
                       thetaNA %>% mutate(pop = "North America"))

theta.plot <- ggplot(theta.obs, aes(x = w_nsites, fill = pop)) +
  geom_histogram(alpha = 0.5, position = "identity") +
  scale_fill_manual(values = c("salmon", "deepskyblue3"),
                    labels = c("Argentina", "North America")) +
  labs(x = "Watterson's \u03B8 / n sites",
       y = "# of Regions") +
  theme_classic() +
  theme(strip.background = element_blank(),
        strip.text = element_text(face = "bold"),
        text = element_text(size = 9),
        legend.position = "none")

pi.plot <- ggplot(theta.obs, aes(x = p_nsites, fill = pop)) +
  geom_histogram(alpha = 0.5, position = "identity") +
  scale_fill_manual(values = c("salmon", "deepskyblue3"),
                    labels = c("Argentina", "North America")) +
  labs(x = "\u03C0 / n sites",
       y = "# of Regions") +
  theme_classic() +
  theme(strip.background = element_blank(),
        strip.text = element_text(face = "bold"),
        text = element_text(size = 9),
        legend.position = "none")

het.plot <- ggplot(het.obs, aes(x = het, fill = loc)) +
  geom_histogram(alpha = 0.5, position = "identity") +
  scale_fill_manual(values = c("salmon", "deepskyblue3"),
                    labels = c("Argentina", "North America")) +
  labs(x = "Heterozygosity", fill = "Population",
       y = "# of Individuals") +
  theme_classic() +
  theme(strip.background = element_blank(),
        strip.text = element_text(face = "bold"),
        text = element_text(size = 9),
        legend.position = c(0.75, 0.75),
        legend.key.size = unit(0.3, 'cm'))


diversity.plots <- het.plot + theta.plot + pi.plot +
  plot_layout(nrow = 3)

ggsave("figures/Figure2_het_theta_pi_20260106.pdf",
       diversity.plots, device=cairo_pdf,
       width = 3,
       height = 5,
       units = "in")

#### Statistical test summary of observed results

# test whether heterozygosity is different between locations
wilcox.test(het ~ loc, data = het.obs)
# W = 0, p-value = 0.0001748
# Means:
# Argentina: 0.00609
# North America: 0.00670
# small difference in mean, difference driven by outliers in Argentina/
# no overlap

# test whether Watterson's theta is different between locations
wilcox.test(w_nsites ~ pop, data = theta.obs)
# W = 3754561181, p-value < 2.2e-16
# Means:
# Argentina: 0.00764
# North America: 0.00839

# test wether pi is different between locations
wilcox.test(p_nsites ~ pop, data = theta.obs)
# W = 4502220446, p-value = 0.8038
# Means:
# Argentina: 0.00710
# North America: 0.00712

# repeat for Fst

# read the Fst data
fst.obs <- read_tsv("data/slidingwindow_PBS_arg_east_west_10kb.tsv") %>%
  pivot_longer(c(Fst01, Fst02, Fst12),
               names_to = "variable",
               values_to = "Fst") %>%
  mutate(pops = if_else(variable == "Fst01",
                        "arg_east",
                        if_else(variable == "Fst02",
                                "arg_west",
                                "east_west")))

# calculate differences in Fst
group_by(fst.obs, pops) %>%
  summarize(FstMean = mean(Fst))
# arg_east = 0.0720
# arg_west = 0.127
# east_west = 0.0358

# check significance of difference in Fst
arg_arg_wilcox <- wilcox.test(Fst ~ pops, 
                               data = filter(fst.obs,
                                             pops %in% c("arg_east", 
                                                         "arg_west")))$p.value

arg_east_west_wilcox <- wilcox.test(Fst ~ pops, 
                                    data = filter(fst.obs,
                                                  pops %in% c("arg_east", 
                                                              "east_west")))$p.value

arg_west_east_wilcox <- wilcox.test(Fst ~ pops, 
                                    data = filter(fst.obs,
                                                  pops %in% c("arg_west", 
                                                              "east_west")))$p.value

# correct for multiple tests
p.adjust(c(arg_arg_wilcox, arg_east_west_wilcox, arg_west_east_wilcox),
         method = "BH")
# results
# p < 2.2e-16 for all comparisons

# re-create Fst plot
Fst.obs.plot <- ggplot(fst.obs %>%
                         # re-order populations
                         mutate(pops = factor(pops,
                                              levels = c("arg_west",
                                                         "arg_east",
                                                         "east_west"))), 
                       aes(x = pops, y = Fst)) +
  geom_jitter(pch = 21, cex = 1.5, col = "#1AB3E6E6",
              fill = "#B333E666") +
  scale_x_discrete(labels = c("Argentina\nWest North America",
                              "Argentina\nEast North America",
                              "East North America\nWest North America")) +
  labs(y = "Weighted FST") +
  theme_classic() +
  theme(strip.background = element_blank(),
        strip.text = element_text(face = "bold"),
        text = element_text(size = 12),
        axis.title.x = element_blank(),
        axis.ticks.x = element_blank())

ggsave("figures/Figure1_Fst_20260613.pdf",
       Fst.obs.plot,
       width = 5,
       height = 3.5,
       units = "in")

ggsave("figures/Figure1_Fst_20260613.png",
       Fst.obs.plot,
       width = 5,
       height = 3.5,
       units = "in",
       dpi = 500)

# create plot of PBS compared between populations

# format PBS
pbs.obs <- fst.obs %>%
  select(PBS0, PBS1, PBS2) %>%
  pivot_longer(c(PBS0, PBS1, PBS2), names_to = "variable",
             values_to = "PBS") %>%
  mutate(pops = if_else(variable == "PBS0",
                        "arg_west",
                        if_else(variable == "PBS1",
                                "arg_east",
                                "east_west")))
# create plot
PBS.obs.plot <- ggplot(pbs.obs %>%
                         # re-order populations
                         mutate(pops = factor(pops,
                                              levels = c("arg_west",
                                                         "arg_east",
                                                         "east_west"))), 
                       aes(x = pops, y = PBS)) +
  geom_jitter(pch = 21, cex = 1.5, col = "#1AB3E6E6",
              fill = "#B333E666") +
  labs(y = "Population Branch Statistic",
       x = "Focal Population") +
  scale_x_discrete(labels = c("Argentina", "West", "East")) +
  theme_classic() +
  theme(strip.background = element_blank(),
        strip.text = element_text(face = "bold"),
        text = element_text(size = 12))

ggsave("figures/Figure1_PBS_20260521.pdf",
       PBS.obs.plot,
       width = 4.5,
       height = 3.5,
       units = "in")


ggsave("figures/Figure1_PBS_20260521.png",
       PBS.obs.plot,
       width = 4.5,
       height = 3.5,
       units = "in",
       dpi = 500)

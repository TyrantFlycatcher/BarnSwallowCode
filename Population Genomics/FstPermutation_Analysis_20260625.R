# Jeremy Summers
# This script analyzes the results of the Fst permutation tests

library(tidyverse)


# read Fst permutation results
all_fst.files <- list.files(path = "data/randFstOutput/all/",
                       pattern = "*.tsv", full.names = TRUE)

# re-order by iteration number
all_fst.files <- all_fst.files[order(as.numeric(str_extract(all_fst.files,
                                                              "[[:digit:]]+")))]

# load fst output files
fst.sim <- lapply(all_fst.files,
                   function(x) 
                     read_tsv(x,
                              # make function less verbose
                              show_col_types = FALSE,
                   skip = 1,
                   col_names = c("region", "chr", "midPos",
                                 "Nsites", "Fst01", "Fst02",
                                 "Fst12", "PBS0", "PBS1", "PBS2"))) %>%
  # mark iteration (note: iter here refers to the order in the file list)
  bind_rows(.id = "iter")

# get observed fst values
fst.obs <- read_tsv("data/slidingwindow_PBS_arg_east_west_10kb.tsv")

fst.obs.long <- fst.obs %>%
  pivot_longer(c(Fst01, Fst02, Fst12),
               names_to = "variable",
               values_to = "Fst") %>%
  mutate(pops = if_else(variable == "Fst01",
                        "arg_west",
                        if_else(variable == "Fst02",
                                "arg_east",
                                "east_west")))

# summarize Fst values across the genome
fst.permute.summary <- fst.sim %>%
  group_by(iter) %>%
  summarize(Fst = mean(c(Fst01, Fst02, Fst12)),
            PBS = mean(c(PBS0, PBS1, PBS2))) %>%
  # get 95% interval
  summarize(Fstub = quantile(Fst, 0.975),
            Fstlb = quantile(Fst, 0.025),
            PBSub = quantile(PBS, 0.975),
            PBSlb = quantile(PBS, 0.025))

# get PBS values to compare to permutations
pbs.obs <- fst.obs %>%
  select(PBS0, PBS1, PBS2) %>%
  pivot_longer(c(PBS0, PBS1, PBS2), names_to = "variable",
               values_to = "PBS") %>%
  mutate(pops = if_else(variable == "PBS0",
                        "arg",
                        if_else(variable == "PBS1",
                                "east",
                                "west")))
# create plot
PBS.obs.plot <- ggplot(pbs.obs %>%
                         # re-order populations
                         mutate(pops = factor(pops,
                                              levels = c("arg",
                                                         "west",
                                                         "east"))), 
                       aes(x = pops, y = PBS)) +
  geom_jitter(pch = 21, cex = 1.5, col = "#1AB3E6E6",
              fill = "#B333E666") +
  geom_hline(data = fst.permute.summary,
             aes(yintercept = PBSub,
                 col = "permute"),
             lty = "longdash",
             linewidth = 0.4) +
  geom_hline(data = fst.permute.summary,
             aes(yintercept = PBSlb,
                 col = "permute"),
             lty = "longdash",
             linewidth = 0.4) +
  labs(y = "Population Branch Statistic",
       x = "Focal Population",
       col = "") +
  scale_x_discrete(labels = c("Argentina", "West", "East")) +
  scale_color_manual(values = c("permute" = "gray60"),
                     labels = c("permute" = "Randomized\nPermutation\nRange")) +
  theme_classic() +
  theme(strip.background = element_blank(),
        strip.text = element_text(face = "bold"),
        text = element_text(size = 12),
        legend.position = c(0.5, 0.95))

ggsave("figures/Figure1_PBS_20260625.pdf",
       PBS.obs.plot,
       width = 4.5,
       height = 3.5,
       units = "in")


ggsave("figures/Figure1_PBS_20260625.png",
       PBS.obs.plot,
       width = 4.5,
       height = 3.5,
       units = "in",
       dpi = 500)

# Create Fst figure with permutation lines
Fst.plot <- ggplot(fst.obs.long %>%
                         # re-order populations
                         mutate(pops = factor(pops,
                                              levels = c("arg_west",
                                                         "arg_east",
                                                         "east_west"))), 
                       aes(x = pops, y = Fst)) +
  geom_jitter(pch = 21, cex = 1.5, col = "#1AB3E6E6",
              fill = "#B333E666") +
  geom_hline(data = fst.permute.summary,
             aes(yintercept = Fstub,
                 col = "permute"),
             lty = "longdash",
             linewidth = 0.4) +
  geom_hline(data = fst.permute.summary,
             aes(yintercept = Fstlb,
                 col = "permute"),
             lty = "longdash",
             linewidth = 0.4) +
  labs(y = "Weighted FST", col = "") +
  scale_color_manual(values = c("permute" = "gray80"),
                     labels = c("permute" = "Randomized\nPermutation\nRange")) +
  theme_classic() +
  theme(strip.background = element_blank(),
        strip.text = element_text(face = "bold"),
        text = element_text(size = 12),
        axis.text.x = element_blank(),
        axis.title.x = element_blank(),
        axis.ticks.x = element_blank(),
        legend.position = c(0.8, 0.9))

ggsave("figures/Figure1_Fst_with_permutation_20260331.pdf",
       Fst.plot,
       width = 4.5,
       height = 3.5,
       units = "in")

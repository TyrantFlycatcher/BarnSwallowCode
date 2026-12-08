#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Created on Fri Jul 19 17:19:02 2024

@author: mzp5919
"""

import msprime,tskit
import numpy as np

p0 =[]
p1= []

demography = msprime.Demography()

demography.add_population(
    name="NorthAmerica",
    initial_size=31881,
    growth_rate=-0.015,
    # NOTE: we have to set this flag if we have a population that's
    # ancestral in a population split *and* is contemporary population.
    initially_active=True,)

demography.add_population(
    name="Argentina",
    initial_size=312022261,
    growth_rate=0.5752,)

demography.set_migration_rate(source="Argentina", dest="NorthAmerica",rate=1e-5)

demography.add_population_split(time = 30, derived = ["Argentina"], ancestral = "NorthAmerica")
demography.add_migration_rate_change(time=30, rate=0, source="Argentina", dest="NorthAmerica")

#demography.add_population_parameters_change(time=29, population="Argentina", initial_size= 0)

demography.add_population_parameters_change(time=31, population="NorthAmerica", initial_size= 50000, growth_rate = 0.0)



print(demography)


#demography.set_symmetric_migration_rate(["NorthAmerica", "Argentina"], 9.6e-1)

ts = msprime.sim_ancestry({"NorthAmerica":40, "Argentina":40}, demography=demography, sequence_length= 20000000, recombination_rate= 3.1e-8)
mts = msprime.sim_mutations(ts, rate = 4.42e-9)

# -------------------------------------------
# Assume the above simulation is correct 
# for now.
# Start from following calculation.
# -------------------------------------------

# -------------------------------------------
# Get the id of individuals and put them into
# different pop list
# p1 is North America; p2 is Argentina
# -------------------------------------------

for pop,ind in zip(mts.individual_populations,mts.individuals()):
	if pop == 0:
		p0.append(ind.id)
	elif pop == 1:
		p1.append(ind.id)
        
# -------------------------------------------
# To calculate individual heterozygosity
# -------------------------------------------     
        
ind_heter_p0 = 0
ind_heter_p1 = 0

for i in p0: 
    ind_heter_p0 = mts.diversity(sample_sets=(mts.individual(i).nodes[0],mts.individual(i).nodes[1]), mode = "site") + ind_heter_p0

for j in p1: 
    ind_heter_p1 = mts.diversity(sample_sets=(mts.individual(j).nodes[0],mts.individual(j).nodes[1]), mode = "site") + ind_heter_p1
        
individual_heterozygosity_North_America = ind_heter_p0/40
individual_heterozygosity_Argentina = ind_heter_p1/40


with open('ind_heter.txt','a') as file0:
    print(f"NorthAmerica: {individual_heterozygosity_North_America}",file=file0)
    print(f"Argentina: {individual_heterozygosity_Argentina}",file=file0)

# ------------------------------------------
# To calculate pairwise theta pi and Fst
# ------------------------------------------

# Chooese the sample nodes of samples from p0 and p1
# Choose these sample nodes for following calculation


pop0_sample = np.random.choice(mts.samples(population=0), size=80, replace=False)
pop1_sample = np.random.choice(mts.samples(population=1), size=80, replace=False)

theta_pi_p0 = mts.diversity(sample_sets= pop0_sample, mode = "site")
theta_pi_p1 = mts.diversity(sample_sets= pop1_sample, mode = "site")

with open('theta_pi.txt','a') as file1:
    print(f"NorthAmerica: {theta_pi_p0}",file=file1)
    print(f"Argentina: {theta_pi_p1}",file=file1)



with open("output.vcf", "w") as vcf_file:
    mts.write_vcf(vcf_file)

#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Created on Mon Oct 21 13:23:19 2024

@author: Mingzuyu Pan

If you have any question about my script, please contact me at mzp5919@psu.edu

Thank you!
"""
# =============================================================================
# README:
# The goal of this script is to calculate FROH for all the classes of ROH and 
# total FROH.(sub ROH and total ROH)
#
# The output of this script can be divided into two categories:
# 1. Processed ROH summary, which contains all the FROH and raw data for all
# replicates and samples. I also fixed some formart error in these files.
# 2. A new summary, which only contains FROH for all the samples. If you only
# want to focus on FROH instead of raw ROH results, just use this new summary.
# =============================================================================

import pandas as pd

number_of_replicates = 20
number_of_sample_NorthAmerica = 40
number_of_sample_Argentina = 40
length_of_genome = 20000000

summary_A = pd.DataFrame()
summary_B = pd.DataFrame()
summary_C = pd.DataFrame()
summary_D = pd.DataFrame()
summary_E = pd.DataFrame()
summary_F = pd.DataFrame()
summary_TOTAL = pd.DataFrame()
summary_all = pd.DataFrame()

for i in range(number_of_replicates):
    path = "./NorthAmerica_roh_sum_"+str(i+1)+".txt"
    original = pd.read_table(path, sep=' ', header=0, engine='python')   
    original.columns = ['Name', 'pop', 'nA', 'A', 'nB', 'B', 'nC', 'C', 'nD', 'D', 'nE', 'E', 'nF', 'F', 'nTOTAL', 'TOTAL']

    original['FROH_A'] = original['A']/length_of_genome
    original['FROH_B'] = original['B']/length_of_genome
    original['FROH_C'] = original['C']/length_of_genome
    original['FROH_D'] = original['D']/length_of_genome
    original['FROH_E'] = original['E']/length_of_genome
    original['FROH_F'] = original['F']/length_of_genome
    original['FROH_TOTAL'] = original['TOTAL']/length_of_genome

    original.to_csv("NorthAmerica_roh_sum_"+str(i+1)+"_processed.txt", sep='\t', index=False, mode='w')
    if i == 0:
        summary_A['Name']=original["Name"]
        summary_B['Name']=original["Name"]
        summary_C['Name']=original["Name"]
        summary_D['Name']=original["Name"]
        summary_E['Name']=original["Name"]
        summary_F['Name']=original["Name"]
        summary_TOTAL['Name']=original["Name"]
        summary_all['Name']=original["Name"]
        
    summary_A["FROH_A_"+str(i+1)]=original['FROH_A']
    summary_B["FROH_B_"+str(i+1)]=original['FROH_B']
    summary_C["FROH_C_"+str(i+1)]=original['FROH_C']
    summary_D["FROH_D_"+str(i+1)]=original['FROH_D']
    summary_E["FROH_E_"+str(i+1)]=original['FROH_E']
    summary_F["FROH_F_"+str(i+1)]=original['FROH_F']
    summary_TOTAL["FROH_TOTAL_"+str(i+1)]=original['FROH_TOTAL']
    
summary_all['A_Average'] = summary_A.iloc[:, 1:].sum(axis=1)/number_of_replicates
summary_all['B_Average'] = summary_B.iloc[:, 1:].sum(axis=1)/number_of_replicates
summary_all['C_Average'] = summary_C.iloc[:, 1:].sum(axis=1)/number_of_replicates
summary_all['D_Average'] = summary_D.iloc[:, 1:].sum(axis=1)/number_of_replicates
summary_all['E_Average'] = summary_E.iloc[:, 1:].sum(axis=1)/number_of_replicates
summary_all['F_Average'] = summary_F.iloc[:, 1:].sum(axis=1)/number_of_replicates
summary_all['TOTAL_Average'] = summary_TOTAL.iloc[:, 1:].sum(axis=1)/number_of_replicates


sum_first_40 = summary_all.iloc[:40, 1:].sum()/number_of_sample_NorthAmerica
sum_first_40_df = pd.DataFrame([sum_first_40], columns=summary_all.columns[1:])
sum_first_40_df.insert(0, summary_all.columns[0], 'Average_North_America')

sum_last_40 = summary_all.iloc[41:, 1:].sum()/number_of_sample_Argentina
sum_last_40_df = pd.DataFrame([sum_last_40], columns=summary_all.columns[1:])
sum_last_40_df.insert(0, summary_all.columns[0], 'Average_Argentina')
summary_all = pd.concat([summary_all, sum_first_40_df,sum_last_40_df]).reset_index(drop=True)

summary_all.to_csv("FROH_summary.txt", sep='\t', index=False, mode='w')
    
    


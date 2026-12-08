#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Created on Mon Oct 21 15:19:15 2024

@author: mzp5919
"""

import pandas as pd

migration_rate = ['0','1e-6','1e-5','1e-4','1e-2']
start_pop_size = ['6','10','100']

summary = pd.DataFrame(columns=['Name', 'A_Average', 'B_Average', 'C_Average', 'D_Average', 'E_Average','F_Average', 'TOTAL_Average'])

for i in range(len(start_pop_size)):
    for j in range(len(migration_rate)):
        path = './start_'+str(start_pop_size[i])+"/mig_"+str(migration_rate[j])+"/FROH_summary.txt"
        original = pd.read_table(path, sep='\t', header=0, engine='python') 
        print(start_pop_size[i])
        print(migration_rate[j])
        summary.loc['North Amrica-start_'+str(start_pop_size[i])+'-mig_'+str(migration_rate[j])] = original.iloc[80]
        summary.loc['Argentina-start'+str(start_pop_size[i])+'-mig_'+str(migration_rate[j])] = original.iloc[81]
        
summary = summary.drop(columns=['Name'])

summary.to_excel("FROH_summary.xlsx")
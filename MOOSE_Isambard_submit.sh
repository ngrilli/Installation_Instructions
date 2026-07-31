#!/bin/bash

#SBATCH --job-name=MOOSE_Simulation
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=144
#SBATCH --cpus-per-task=1
#SBATCH --time=23:59:00
#SBATCH --mem=220G

source .bashrc

module load PrgEnv-gnu/8.7.0
module load cray-python/3.12.12
pip install pyaml
pip install jinja2
pip install packaging
pip install pandas
pip install numpy
export PATH="$HOME/packages/cmake/bin:$PATH"

cd /home/username/projects/folder

srun -n 144 ~/projects/c_pfor_am/c_pfor_am-opt -i input.i > log.txt


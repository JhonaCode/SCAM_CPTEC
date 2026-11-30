conda deactivate
conda deactivate
 
module purge

unset LOADEDMODULES _LMFILES_

module load PrgEnv-intel
module load craype-x86-turin
module load cray-python          # cray-python/3.11.7

module load cray-netcdf-hdf5parallel/4.9.0.15
module load cray-hdf5-parallel/1.14.3.3
module load cray-parallel-netcdf/1.12.3.15

module load autoconf
module load cray-mpich           # cray-mpich/8.1.31
module load cray-pals

### Special Runtime Environment: HPE Slingshot/Libfabric ###
export FI_CXI_RDZV_THRESHOLD=131072
export FI_CXI_RDZV_EAGER_SIZE=2048
export FI_CXI_OFLOW_BUF_SIZE=25165824

export FI_CXI_REQ_BUF_SIZE=25165824
export FI_CXI_DEFAULT_CQ_SIZE=2097152
export FI_CXI_REQ_BUF_MAX_CACHED=0
export FI_CXI_REQ_BUF_MIN_POSTED=10

export FI_CXI_RX_MATCH_MODE=hybrid
export FI_CXI_DEFAULT_TX_SIZE=8192

export FI_LOG_PROV=cxi
###

ulimit -c unlimited
ulimit -v unlimited
ulimit -s unlimited
export OMP_NUM_THREADS=1
export OMPI_MCA_btl_openib_allow_ib=1
export OMPI_MCA_btl_openib_if_include="mlx5_0:1"
export PMIX_MCA_gds=hash
export MPI_PARAMS="-iface ib0 -bind-to core -map-by core"

export CC=cc
export CXX=CC
export FC=ftn
export F77=ftn
export F90=ftn

export SFC=ftn
export SCC=cc
export SCXX=CC

export MPIFC=ftn
export MPIF77=ftn
export MPIF90=ftn
export MPICC=cc
export MPICXX=CC

export NETCDF_PATH=$NETCDF_DIR

export NETCDF=${NETCDF_DIR}
export PNETCDF=${PNETCDF_DIR}
export PARALLEL_NETCDF_DIR=${PNETCDF_DIR}
export NETCDFDIR=${NETCDF}
export PNETCDFDIR=${PNETCDF}

export ESMF_RUNTIME_PROFILE=ON
export ESMF_RUNTIME_PROFILE_OUTPUT=SUMMARY

# CESM
#Remember to change the "local" definition in the following directories. 

project=/p/projetos/aamazon/jhonatan.aguirre
export WORK_DIR=${project}/SCAM_CPTEC
export CESMROOT=${project}/scam/scam_root
export SCRATCH=${project}/scam/scam_out
export CESMDATAROOT=${project}/CESM_DATA #/p/projetos/gtc/jhonatan.aguirre/CESM_DATA


#Creating link to netcfd 
# pkg-config configuration
PKG_CONFIG_DIR="/tmp/$USER/cesm-pkgconfig"

mkdir -p "$PKG_CONFIG_DIR"

ln -sf "$NETCDF_DIR/lib/pkgconfig/netcdf_parallel.pc" \
       "$PKG_CONFIG_DIR/netcdf.pc"

ln -sf "$NETCDF_DIR/lib/pkgconfig/netcdf-fortran_parallel.pc" \
       "$PKG_CONFIG_DIR/netcdf-fortran.pc"

export PKG_CONFIG_PATH="$PKG_CONFIG_DIR:$PE_INTEL_FIXED_PKGCONFIG_PATH${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"

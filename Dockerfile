FROM dhi.io/nvidia-cuda:13.2-debian13-cudnn-dev AS builder

# For now, this image includes various related tools (instead of a
# minimal install of uncalled4).

# Prevent Python from writing .pyc files and enable unbuffered logging
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Install dependencies (note: some of these may already be installed in the base image,
# but hopefully that won't be a problem).
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    build-essential \
    python3-dev \
    cmake \
    zlib1g-dev \
    libhdf5-dev \
    vim \
    && rm -rf /var/lib/apt/lists/*


# Install uncalled4 directly from the GitHub repository into the venv
# (Disabled, in order to debug why this isn't working.)
# RUN pip install --no-cache-dir git+https://github.com/skovaka/uncalled4.git

# Create a working directory for data analysis
#WORKDIR /data

# Create a non-root user and grant access to the working directory
WORKDIR /home/appuser
RUN useradd -m -u 1000 appuser && chown appuser:appuser /home/appuser
USER appuser

# Create a virtual environment
RUN python -m venv .venv
ENV PATH=".venv/bin:$PATH"

# Update pip
RUN pip install --upgrade pip

# Install PyTorch (includes bundled CUDA 12.x libraries)
RUN pip install --no-cache-dir torch

# Install uncalled4 (version which doesn't support FAST5, but doesn't require HDF5)
# from GitHub
# RUN pip install --no-cache-dir git+https://github.com/joshtburdick/uncalled4.git

ENTRYPOINT ["bash"]

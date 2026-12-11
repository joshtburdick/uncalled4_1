FROM python:3.15.2-slim-trixie AS builder

# For now, this image includes various related tools (instead of a
# minimal install of uncalled4).

# Prevent Python from writing .pyc files and enable unbuffered logging
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Install dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    build-essential \
    cmake \
    zlib1g-dev \
    libhdf5-dev \
    && rm -rf /var/lib/apt/lists/*

# Create a virtual environment to isolate the installation
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

# Install uncalled4 directly from the GitHub repository into the venv
# (Disabled, in order to debug why this isn't working.)
# RUN pip install --no-cache-dir git+https://github.com/skovaka/uncalled4.git

# Create a working directory for data analysis
WORKDIR /data

# Create a non-root user and grant access to the working directory
RUN useradd -m -u 1000 appuser && chown appuser:appuser /data
USER appuser

# Set the default entrypoint
ENTRYPOINT ["bash"]

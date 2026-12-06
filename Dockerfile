# Stable tagged image (not "latest")
FROM quay.io/jupyter/scipy-notebook:2026-02-19

USER root

# Copy pinned requirements
COPY requirements.txt /tmp/requirements.txt

# Install Python packages
RUN pip install --no-cache-dir -r /tmp/requirements.txt \
    && rm /tmp/requirements.txt

# Ensure widgets work in JupyterLab
RUN jupyter labextension enable "@jupyter-widgets/jupyterlab-manager"

USER ${NB_UID}

EXPOSE 9999

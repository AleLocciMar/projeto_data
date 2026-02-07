# Usa a imagem oficial do Miniconda
FROM continuumio/miniconda3

# Define a pasta de trabalho dentro do container
WORKDIR /app

# Copia o seu environment.yml (que você exportou do ambiente 'data') para o container
COPY environment.yml .

# Cria o ambiente Conda dentro do Docker. 
# O parâmetro -n project_env dá um nome padrão para facilitar a conexão com o PyCharm
RUN conda env create -f environment.yml -n project_env && \
    conda clean -afy

# Adiciona o ambiente ao PATH para que o Docker use o Python correto
ENV PATH /opt/conda/envs/project_env/bin:$PATH

# Instala o Jupyter Lab e o Kernel para garantir que ele rode o ambiente 'project_env'
RUN conda install -c conda-forge jupyterlab ipykernel -y && \
    python -m ipykernel install --user --name project_env --display-name "Python (Data-Docker)"

# Expõe a porta que o Jupyter usa
EXPOSE 8888

# Comando que inicia o Jupyter Lab quando o container sobe
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--no-browser", "--allow-root"]

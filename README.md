# **Command Lines**

create python env eith the name: .venv

`python -m venv .venv`

``` python
#Run these every time for CODESPACES
python -m venv .venv # Create python env.
source .venv/bin/ativate # activate python env
pip install -r requirements.txt 
python scripts/data_extract.py
print('Hello World')
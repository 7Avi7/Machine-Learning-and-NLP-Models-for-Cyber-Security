# Run on Windows

Open this folder in File Explorer, enter cmd in the address bar, and press Enter. With Python 3.12 installed, run these commands in order. If your version is 3.11, use -3.11 instead of -3.12 in the first command.

~~~bat
py -3.12 -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe -m notebook
~~~

On later runs in the same location use the last command only. Copy this whole folder when moving the project and recreate .venv on the destination. project_data.py finds CSVs in this folder or its immediate subfolders. For GitHub, the included .gitattributes tracks attacks.csv and cve_corpus.csv with Git LFS.

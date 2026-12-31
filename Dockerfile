FROM python:3.10-slim

WORKDIR /app

COPY  requirements.txt . 

RUN pip install --no-cache-dir -r requirements.txt

COPY . .


EXPOSE 8501

ENV DEBUG = False
ENV PORT = 8501
ENV HUNTS_CSV_FILE = ./hunts.csv
ENV PHASEDS_CSV_FILE = ./phased.csv

CMD [ "streamlit","run", "main.py", "--server.address","0.0.0.0","--server.port","8501"]

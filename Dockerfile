FROM python:3.12-slim

WORKDIR /app

COPY Nooru_Smart_Trading_Bot.zip .

RUN python -m zipfile -e Nooru_Smart_Trading_Bot.zip /app

WORKDIR /app/Nooru_Smart_Trading_Bot

RUN python -m unittest -v

CMD ["python", "-u", "bot.py", "run", "--data", 

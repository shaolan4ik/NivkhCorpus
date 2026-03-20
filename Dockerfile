FROM python:3.11-slim

WORKDIR /app

# Установка системных зависимостей
RUN apt-get update && apt-get install -y \
    gcc \
    && rm -rf /var/lib/apt/lists/* \
    && apt-get clean

# Сначала копируем только зависимости для кэширования
COPY requirements.txt .
#COPY backend/extractor/requirements_extractor.txt ./backend/extractor/

# Установка Python-пакетов
RUN pip install --no-cache-dir -r requirements.txt #\
 #   && pip install --no-cache-dir -r ./backend/extractor/requirements_extractor.txt

# Создаём структуру папок
RUN mkdir -p /app/backend/extractor/Input/main \
    && mkdir -p /app/backend/extractor/Output \
    && mkdir -p /app/backend/extractor/Rules/24 \
    && mkdir -p /app/frontend/static

# Копируем весь проект (кроме того, что в .dockerignore)
COPY . .

# Проверяем, что main.py существует
RUN test -f main.py || (echo "❌ main.py not found!" && exit 1)

# Создаём маркер Docker
RUN touch /.dockerenv

EXPOSE 8000

# Используем exec форму для корректной обработки сигналов
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]

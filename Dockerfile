FROM python:3.12-alpine
WORKDIR /app
COPY credentials.env ./
RUN set -a && . ./credentials.env && python3 -c "import os;print('auth ok' if os.environ.get('GATEWAY_API_KEY') else 'missing')"
RUN rm -f ./credentials.env
COPY smoke.py .
CMD ["python", "smoke.py"]

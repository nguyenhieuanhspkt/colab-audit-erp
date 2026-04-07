# Sử dụng Python bản slim để nhẹ máy
FROM python:3.10-slim

# Cài đặt các công cụ bổ trợ hệ thống
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Tạo thư mục làm việc trong máy ảo Docker
WORKDIR /app

# Copy danh sách thư viện và cài đặt
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy toàn bộ code và dữ liệu từ Drive vào máy ảo
COPY . .

# Mở cổng 8501 cho Streamlit
EXPOSE 8501

# Lệnh khởi chạy
CMD ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0"]
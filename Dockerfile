# 1. ベースとなるPythonのイメージを指定
FROM python:3.12

# 2. 環境変数の設定（Pythonの出力をリアルタイムに表示し、キャッシュを作らない設定）
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# 3. コンテナ内の作業ディレクトリを作成・移動
WORKDIR /code

# 4. 依存関係のインストール（mysqlclientのビルドに必要なシステムパッケージも追加）
RUN apt-get update && apt-get install -y \
    default-libmysqlclient-dev \
    build-essential \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# 5. requirements.txtをコピーしてライブラリをインストール
COPY requirements.txt /code/
RUN pip install --no-cache-dir -r requirements.txt

# 6. プロジェクトの全ファイルをコピー
COPY . /code/

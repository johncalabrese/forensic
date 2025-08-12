CREATE DATABASE IF NOT EXISTS ethereum;

-- Replace placeholders with actual values or use env expanding in your client
CREATE OR REPLACE TABLE ethereum.blocks_ext
ENGINE = S3('https://s3.amazonaws.com/<S3_BUCKET>/<S3_PREFIX>/blocks/*', '<AWS_KEY>', '<AWS_SECRET>', 'Parquet');

CREATE OR REPLACE TABLE ethereum.transactions_ext
ENGINE = S3('https://s3.amazonaws.com/<S3_BUCKET>/<S3_PREFIX>/transactions/*', '<AWS_KEY>', '<AWS_SECRET>', 'Parquet');

CREATE OR REPLACE TABLE ethereum.logs_ext
ENGINE = S3('https://s3.amazonaws.com/<S3_BUCKET>/<S3_PREFIX>/logs/*', '<AWS_KEY>', '<AWS_SECRET>', 'Parquet');

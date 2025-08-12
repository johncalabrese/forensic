CREATE TABLE IF NOT EXISTS ethereum.blocks
ENGINE = MergeTree
ORDER BY (number)
PARTITION BY toDate(timestamp)
AS SELECT * FROM ethereum.blocks_ext;

CREATE TABLE IF NOT EXISTS ethereum.transactions
ENGINE = MergeTree
ORDER BY (block_number, index)
PARTITION BY toDate(block_timestamp)
AS SELECT * FROM ethereum.transactions_ext;

CREATE TABLE IF NOT EXISTS ethereum.logs
ENGINE = MergeTree
ORDER BY (block_number, log_index)
PARTITION BY toDate(block_timestamp)
AS SELECT * FROM ethereum.logs_ext;

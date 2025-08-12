-- Minimal ABI registry for hot events
CREATE TABLE IF NOT EXISTS ethereum.abi_registry (
  signature String,
  abi_json  String
) ENGINE = MergeTree ORDER BY signature;

-- ERC20 Transfer
INSERT INTO ethereum.abi_registry VALUES
('0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef',
 '[{"anonymous":false,"inputs":[{"indexed":true,"name":"from","type":"address"}, {"indexed":true,"name":"to","type":"address"},{"indexed":false,"name":"value","type":"uint256"}],"name":"Transfer","type":"event"}]');

-- Example decoded view (adjust UDF names to your bundle)
CREATE VIEW IF NOT EXISTS ethereum.erc20_transfers AS
SELECT
  l.block_number,
  l.block_timestamp,
  l.address AS token,
  evm_event_indexed_address(l.topics[2]) AS "to",
  evm_event_indexed_address(l.topics[1]) AS "from",
  evm_event_uint256(l.data, 0) AS value_raw
FROM ethereum.logs l
WHERE l.topics[1] = unhex('ddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef');

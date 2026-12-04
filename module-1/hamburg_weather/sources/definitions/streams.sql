-- Create a stream that tracks new rows landing in ORDER_HEADER
DEFINE STREAM {{env}}_tasty_bytes.raw_pos.order_header_stream
  ON TABLE {{env}}_tasty_bytes.raw_pos.order_header;

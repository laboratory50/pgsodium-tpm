CREATE EXTENSION IF NOT EXISTS pgsodium;
ALTER DATABASE supplier_service SET pgsodium.enable_event_trigger TO 'off';
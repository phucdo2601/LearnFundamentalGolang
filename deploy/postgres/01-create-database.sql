-- RUN ONCE, WHEN the postgres data volume is first created.
-- ONE DATABASE per service: each service owns its data.

CREATE DATABASE wallet;

CREATE DATABASE auth;

CREATE DATABASE transfer;
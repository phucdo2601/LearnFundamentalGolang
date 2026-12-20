\set VERBOSITY terse

insert INTO accounts (name, currency, normal_balance)
VALUES ('Bank', 'USD', 'debit') RETURNING id AS bank \gset

insert INTO accounts (name, currency, normal_balance)
VALUES ('alice', 'USD', 'credit') RETURNING id AS alice \gset

insert INTO accounts (name, currency, normal_balance)
VALUES ('bob', 'USD', 'credit') RETURNING id AS bob \gset

BEGIN;

INSERT INTO transactions (description)
VALUES ('alice deposits $50') RETURNING id as tx \gset

INSERT INTO entries (transaction_id, account_id, direction, amount, currency)
VALUES
    (:'tx', :'bank', 'debit', 5000, 'USD'),
    (:'tx', :'alice', 'credit', 5000, 'USD');

COMMIT;

BEGIN;

INSERT INTO transactions (description)
VALUES ('alice pays bob $20') RETURNING id as tx \gset

INSERT INTO entries (transaction_id, account_id, direction, amount, currency)
VALUES
    (:'tx', :'alice', 'debit', 2000, 'USD'),
    (:'tx', :'bob', 'credit', 2000, 'USD');

COMMIT;

INSERT INTO transactions (description)
VALUES ('nothing to see here');

INSERT INTO entries (transaction_id, account_id, direction, amount, currency)
VALUES (:'tx', :'alice', 'debit', -500, 'USD');

INSERT INTO entries (transaction_id, account_id, direction, amount, currency)
VALUES (:'tx', :'alice', 'debit', 500, 'EUR');

insert INTO accounts (name, currency, normal_balance)
VALUES ('carol', 'USD', 'credit');

UPDATE entries set amount = 500000 where account_id = :'alice';

delete from transactions where id = :'tx';

-- Anonymize customer personal data in a Magento 2 database (local use only).
-- Admin users are NOT touched.
-- Emails become customer_<id>@example.test / guest_order_<id>@example.test.
--
-- Column sets differ between Magento versions and extensions. Before running,
-- the agent checks each table/column exists (DESCRIBE) and drops statements
-- for ones that don't. Third-party tables holding personal data (reviews,
-- wishlist sharing, extension tables) are listed in the report, not guessed.

SET FOREIGN_KEY_CHECKS = 0;

-- Customers
UPDATE customer_entity SET
  email      = CONCAT('customer_', entity_id, '@example.test'),
  firstname  = 'Test',
  lastname   = CONCAT('Customer', entity_id),
  middlename = NULL,
  dob        = NULL,
  taxvat     = NULL;

UPDATE customer_address_entity SET
  firstname = 'Test',
  lastname  = CONCAT('Customer', parent_id),
  company   = NULL,
  street    = CONCAT(entity_id, ' Test Street'),
  telephone = '000000000',
  fax       = NULL,
  vat_id    = NULL;

-- Orders
UPDATE sales_order SET
  customer_email     = IF(customer_id IS NULL, CONCAT('guest_order_', entity_id, '@example.test'), CONCAT('customer_', customer_id, '@example.test')),
  customer_firstname = 'Test',
  customer_lastname  = IF(customer_id IS NULL, CONCAT('Guest', entity_id), CONCAT('Customer', customer_id)),
  customer_middlename = NULL,
  customer_dob       = NULL,
  customer_taxvat    = NULL,
  remote_ip          = '127.0.0.1',
  x_forwarded_for    = NULL;

UPDATE sales_order_address SET
  email     = CONCAT('order_address_', entity_id, '@example.test'),
  firstname = 'Test',
  lastname  = CONCAT('Address', entity_id),
  company   = NULL,
  street    = CONCAT(entity_id, ' Test Street'),
  telephone = '000000000',
  fax       = NULL,
  vat_id    = NULL;

UPDATE sales_order_grid SET
  customer_email   = CONCAT('order_', entity_id, '@example.test'),
  customer_name    = 'Test Customer',
  billing_name     = 'Test Customer',
  shipping_name    = 'Test Customer',
  billing_address  = 'Test Street',
  shipping_address = 'Test Street';

UPDATE sales_invoice_grid    SET customer_email = CONCAT('invoice_', entity_id, '@example.test'),    customer_name = 'Test Customer', billing_name = 'Test Customer', billing_address = 'Test Street', shipping_address = 'Test Street';
UPDATE sales_creditmemo_grid SET customer_email = CONCAT('creditmemo_', entity_id, '@example.test'), customer_name = 'Test Customer', billing_name = 'Test Customer', billing_address = 'Test Street', shipping_address = 'Test Street';
UPDATE sales_shipment_grid   SET customer_email = CONCAT('shipment_', entity_id, '@example.test'),   customer_name = 'Test Customer', billing_name = 'Test Customer', shipping_name = 'Test Customer', billing_address = 'Test Street', shipping_address = 'Test Street';

-- Quotes (carts)
UPDATE quote SET
  customer_email     = IF(customer_id IS NULL, CONCAT('guest_quote_', entity_id, '@example.test'), CONCAT('customer_', customer_id, '@example.test')),
  customer_firstname = 'Test',
  customer_lastname  = CONCAT('Quote', entity_id),
  customer_middlename = NULL,
  customer_dob       = NULL,
  customer_taxvat    = NULL,
  remote_ip          = '127.0.0.1';

UPDATE quote_address SET
  email     = CONCAT('quote_address_', address_id, '@example.test'),
  firstname = 'Test',
  lastname  = CONCAT('Address', address_id),
  company   = NULL,
  street    = CONCAT(address_id, ' Test Street'),
  telephone = '000000000',
  fax       = NULL,
  vat_id    = NULL;

-- Newsletter
UPDATE newsletter_subscriber SET
  subscriber_email = CONCAT('subscriber_', subscriber_id, '@example.test');

-- Product reviews (nickname is personal data)
UPDATE review_detail SET nickname = CONCAT('Reviewer', detail_id);

SET FOREIGN_KEY_CHECKS = 1;

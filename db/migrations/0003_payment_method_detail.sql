-- FitGear migration 0003, 7 December 2026.
-- Checkout gained five payment options, so orders now store the
-- payment detail as well as the method: card last 4 digits only,
-- bank transfer reference, JazzCash transaction ID, EasyPaisa
-- transaction ID. Cash on Delivery leaves the detail empty.
-- Run once against the existing live database, in phpMyAdmin, after
-- the redeploy. The app also adds this column itself on startup
-- (src/db.js initDb), and fresh installs get it from db/schema.sql.
-- If the column already exists, this statement fails with a
-- duplicate column error, which means the migration already ran.

ALTER TABLE orders
  ADD COLUMN payment_detail VARCHAR(100) NOT NULL DEFAULT '' AFTER payment_method;

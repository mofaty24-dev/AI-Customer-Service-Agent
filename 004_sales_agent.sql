-- Sales Agent data layer (ShopAssist AI, SDD-001 section 7.3: search_products, get_inventory)
CREATE TABLE IF NOT EXISTS products (
  sku text PRIMARY KEY,
  name text NOT NULL,
  category text NOT NULL,
  description text,
  price_usd numeric(10,2) NOT NULL CHECK (price_usd >= 0),
  stock integer NOT NULL DEFAULT 0 CHECK (stock >= 0),
  attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
  related_skus text[] NOT NULL DEFAULT '{}'
);
CREATE INDEX IF NOT EXISTS products_search_idx ON products
  USING gin (to_tsvector('english', name || ' ' || category || ' ' || coalesce(description,'')));

CREATE TABLE IF NOT EXISTS customer_preferences (
  thread_id text PRIMARY KEY,
  budget_max numeric(10,2),
  preferred_category text,
  use_case text,
  notes text,
  lead_status text CHECK (lead_status IN ('Hot','Warm','Cold')),
  updated_at timestamptz NOT NULL DEFAULT now()
);

INSERT INTO products (sku,name,category,description,price_usd,stock,attributes,related_skus) VALUES
('LAP-001','AeroBook 14','laptop','Quiet fanless 14-inch laptop, 16GB RAM, good for video editing',849.00,12,'{"ram":"16GB","weight_kg":1.3}','{ACC-001,ACC-002}'),
('LAP-002','ProStation 16','laptop','16-inch performance laptop, 32GB RAM, dedicated GPU',1499.00,5,'{"ram":"32GB","gpu":"yes"}','{ACC-001,ACC-003}'),
('LAP-003','StudyLite 13','laptop','Light 13-inch laptop for students, 8GB RAM',499.00,30,'{"ram":"8GB"}','{ACC-002}'),
('PHN-001','Nova X 5G','phone','6.5-inch 5G phone, 128GB, 50MP camera',399.00,25,'{"storage":"128GB"}','{ACC-004}'),
('ACC-001','USB-C Dock 8-in-1','accessory','Dock with HDMI, Ethernet and SD reader',59.00,40,'{}','{}'),
('ACC-002','Laptop Sleeve 14"','accessory','Padded sleeve',19.00,80,'{}','{}'),
('ACC-003','Cooling Pad','accessory','Quiet laptop cooling pad',29.00,0,'{}','{}'),
('ACC-004','Phone Case Nova X','accessory','Shock-proof case',12.00,100,'{}','{}')
ON CONFLICT (sku) DO NOTHING;

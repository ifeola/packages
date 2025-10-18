/* addresses
scans
drivers
packages */

-- SELECT * FROM "addresses";

-- *** The Lost Letter ***

/* SELECT "contents" FROM "packages"
WHERE "contents" LIKE '%congratulatory%' AND "to_address_id" = 854; */

/* SELECT "address" FROM "addresses"
WHERE "address" LIKE '%900 Somerville Avenue%'; */

/* SELECT "address", "type" from "addresses"
WHERE id = (
  SELECT "to_address_id" FROM "packages"
  WHERE "contents" LIKE '%Congratulatory%' AND "from_address_id" = (
    SELECT "id" FROM "addresses" WHERE "address" = '900 Somerville Avenue'
  )
); */

/* SELECT "to_address_id" FROM "packages"
  WHERE "from_address_id" = (
    SELECT "id" FROM "addresses" WHERE "address" = '900 Somerville Avenue'
  ); */

-- *** The Devious Delivery ***
SELECT "to_address_id" FROM "packages" 
WHERE "id" = (  
  SELECT "package_id" FROM "scans"
  WHERE "address_id" = (
    SELECT "id" FROM "packages"
    WHERE "from_address_id" is NULL
  )
);

SELECT "contents" FROM "packages" 
WHERE "from_address_id" is NULL AND "to_address_id" = (  
  SELECT "address_id" FROM "scans"
  WHERE "package_id" = (
    SELECT "id" FROM "packages"
    WHERE "from_address_id" is NULL
  )
);

-- SELECT "to_address_id", "contents" FROM "packages"
-- WHERE "from_address_id" is NULL;


SELECT "type" FROM "addresses" WHERE "id" = 5098;

SELECT "type" FROM "addresses" 
WHERE "id" = (
  SELECT "to_address_id" FROM "packages"
  WHERE "from_address_id" is NULL
);

-- *** The Forgotten Gift ***
Duck debugger
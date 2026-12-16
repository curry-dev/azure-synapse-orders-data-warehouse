# Gold warehouse design (planned)

I would keep the fact grain at one row per OrderID, with Quantity, UnitPrice and TotalAmount. Customer and product dimensions would use their source IDs as natural keys. Geography needs a key that includes Country as well as RegionID because each region spans multiple countries. A date dimension would support daily reporting.

I would build Gold from the complete validated order population, not the demonstration price-filtered subset. Load dimensions first, then upsert facts by OrderID in a dedicated SQL pool using staged updates and inserts in a transaction. Validate uniqueness, foreign-key matches and source totals before publishing. This is a design, not a deployed warehouse.

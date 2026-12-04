-- Fix city_id values to match the locations constants
-- Istanbul districts (kadikoy, besiktas, sisli) -> istanbul
UPDATE profiles SET city_id = 'istanbul', city_name = 'Istanbul'
WHERE city_id IN ('kadikoy', 'besiktas', 'sisli');

module Part1 where

-- count distinct known colors
countDistinct :: String -> Int
countDistinct [] = 0
countDistinct (x : xs)
  | x == '?' = countDistinct xs
  | x `elem` xs = countDistinct xs
  | otherwise = 1 + countDistinct xs

-- select every nth element
everyNth :: Int -> [a] -> [a]
everyNth _ [] = []
everyNth n (x : xs) = x : everyNth n (drop (n - 1) xs)

-- check all groups for conflicting colors
isValidPeriod :: Int -> Int -> String -> Bool
isValidPeriod period checkedGroups _
  | period == checkedGroups = True
isValidPeriod _ _ [] = True
isValidPeriod period checkedGroups (x : xs)
  | countDistinct (everyNth period (x : xs)) <= 1 = isValidPeriod period (checkedGroups + 1) xs
  | otherwise = False

-- find and sum the shortest valid instruction lengths
processBarcodes :: [String] -> Int -> Int
processBarcodes [] _ = 0
processBarcodes (barcode : rest) offset
  | isValidPeriod period 0 barcode = period + processBarcodes rest 0
  | otherwise = processBarcodes (barcode : rest) (offset + 1)
  where
    -- start from the minimum possible instruction length
    period = max 1 (countDistinct barcode) + offset

main :: IO ()
main = do
  -- read from file
  content <- readFile "input.txt"
  let barcodes = lines content

  print (processBarcodes barcodes 0)
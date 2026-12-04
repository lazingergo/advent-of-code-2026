import Part1 (processBarcodes)

main :: IO ()
main = do
  -- read from file
  content <- readFile "input.txt"
  let barcodes = lines content

  print (processBarcodes [concat barcodes] 0)
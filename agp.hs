
listLength :: [t] -> Int
listLength [] = 0
listLength (x:xs) = 1 + listLength xs

maxList :: [Int] -> Int 
maxList [a] = a
maxList (x:xs) = if (restMax > x) then restMax else x 
    where restMax = maxList xs

less :: Int -> [Int] -> [Int]
less x [] = []
less x (y:ys) = if (y<x) then (y:less x ys) else (less x ys)

greateq :: Int -> [Int] -> [Int]
greateq x [] = []
greateq x (y:ys) = if (y>=x) then (y:greateq x ys) else (greateq x ys)

sort :: [Int] -> [Int]
sort [] = []
sort (x:xs) = sort(less x xs) ++ [x] ++ sort(greateq x xs)

addPoints :: Int -> [Int] -> [Int]
addPoints _ [] = []
addPoints k (x:xs) = (x+k):addPoints (k-1) xs 

checkWinners :: Int -> Int -> [Int] -> Int
checkWinners n m [] = 0
checkWinners n m (x:xs) = if(x+n>=m) then 1 + checkWinners n m xs else checkWinners n m xs

champions :: [Int] -> Int 
champions [] = 0
champions xs = checkWinners n m xs  
    where
        n = listLength xs 
        sorted = sort xs 
        m = maxList (addPoints n sorted)
                    
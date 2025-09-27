main :: IO ()
main = do
    -- 1. feladat
    let priceSmall = 990
        diameterSmall = 32
        priceLarge = 1690
        diameterLarge = 45 -- valtozok

        areaSmall = pi * (fromIntegral diameterSmall / 2) ^ 2 -- kis pizza terulete, az atmerojet tort ertekre kell valtani (fromIntegral) mert a pi is tort ertek
        pricePerCm2Small = priceSmall / areaSmall -- elosztjuk az arat a terulettel hogy megkajuk a negyzetcentikenti arat

        areaLarge = pi * (fromIntegral diameterLarge / 2) ^ 2 -- ugyan az a nagyobb pizzaval
        pricePerCm2Large = priceLarge / areaLarge

        betterDeal = pricePerCm2Large < pricePerCm2Small -- bool ertek, true ha a nagyobb pizza negyzetcentikenti ara kisebb mint a kicsie, szoval a nagyobb jobban megerne

    putStrLn $ "Price per cm² (Small): " ++ show pricePerCm2Small -- konzolra kiiras (putStrLn) es a szam valtozot stringge alakitjuk hogy ki lehesesen iratni (show)
    putStrLn $ "Price per cm² (Large): " ++ show pricePerCm2Large -- ugyan ez
    putStrLn $ if betterDeal -- egy egyszeru if ami az elobbi bool alapjan eldonti hogy a nagyobb vagy kisebb eri meg
               then "The large pizza is a better deal!"
               else "The small pizza is a better deal!"

-- 2. feladat
plusOne n = n + 1

-- 3. feladat
double' n = n * 2

-- 4. feladat
three = plusOne (double' (plusOne 0))
five = plusOne (double' (double' (plusOne 0)))
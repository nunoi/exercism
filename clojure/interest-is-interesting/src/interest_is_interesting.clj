(ns interest-is-interesting)

(defn interest-rate
  "Returns the interest rate based on the specified balance."
  [balance]
  (condp <= balance
    5000M 2.475
    1000M 1.621
    0M 0.5
    -3.213))

(defn rate [pctg]
  (bigdec (abs (/ pctg 100))))

(defn annual-balance-update
  "Returns the annual balance update, taking into account the interest rate."
  [balance]
  (+ balance (* balance (rate (interest-rate balance)))))

(defn amount-to-donate
  "Returns how much money to donate based on the balance and the tax-free percentage."
  [balance tax-free-percentage]
  (int
   (condp > balance
     0 0
     (* 2M balance (rate tax-free-percentage)))))

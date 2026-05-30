(ns cars-assemble)

(defn success-rate [speed]
  (condp <= speed
    10 0.77
    9 0.8
    5 0.9
    1 1.0
    0.0))

(defn production-rate
  "Returns the assembly line's production rate per hour,
   taking into account its success rate"
  [speed]
  (float (* speed 221 (success-rate speed))))

(defn working-items
  "Calculates how many working cars are produced per minute"
  [speed]
  (int (/ (production-rate speed) 60)))

(cars-assemble/production-rate 6)

(cars-assemble/working-items 6)

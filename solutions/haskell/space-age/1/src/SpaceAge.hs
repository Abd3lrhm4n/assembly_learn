module SpaceAge (Planet(..), ageOn) where

data Planet = Mercury
            | Venus
            | Earth
            | Mars
            | Jupiter
            | Saturn
            | Uranus
            | Neptune

ageOn :: Planet -> Float -> Float
ageOn planet seconds = earthYears / factor planet
  where
    earthYears = seconds / 60 / 60 / 24 / 365.25
    factor Earth = 1
    factor Mercury = 0.2408467
    factor Venus = 0.61519726
    factor Mars = 1.8808158
    factor Jupiter = 11.862615
    factor Saturn = 29.447498
    factor Uranus = 84.016846
    factor Neptune = 164.79132

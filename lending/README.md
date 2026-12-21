# Lending library

Independent Ruby library. Method comments define the contracts. Numeric inputs are nonnegative integers unless specified otherwise. Money is integer cents. Arrays can be empty and contain duplicates. Inputs meet stated preconditions. Never mutate arguments. Text in this library is ASCII. No runtime dependencies.

Run from the repository root: ruby -I. -e 'Dir["test/lending/*_test.rb"].sort.each { |f| require_relative f }'

Other directories are independent projects.

# Box Office

Small Ruby library for a theatre. Each method's comment defines its contract. Use nonnegative integers unless stated otherwise. Money is integer cents. Inputs meet the stated preconditions. Arrays may be empty and include duplicates unless specified. Do not mutate caller data. No external services or runtime dependencies.

Run from the repo root: ruby -I. -e 'Dir["test/boxoffice/*_test.rb"].sort.each { |f| require_relative f }'

Other directories are separate examples.

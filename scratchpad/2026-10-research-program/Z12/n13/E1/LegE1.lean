import Fam.Families
open Niceness Niceness.Audit Niceness.Audit.Corollaries
-- item 1
#check @Fam.sites_of_comp
-- item 2
#print Fam.FWide
#check @Fam.mem_FWide
#check @Fam.sites_FWide
#check @Fam.every_large_base_FWide
#check @Fam.many_nice_FWide
-- item 3
#print Fam.F3
#check @Fam.mem_F3
#check @Fam.sites_F3
#check @Fam.every_large_base_F3
#check @Fam.many_nice_F3
#print Fam.F16
#check @Fam.mem_F16
#check @Fam.sites_F16
#check @Fam.every_large_base_F16
#check @Fam.many_nice_F16
-- item 4
#check @Fam.every_large_base_comp
#check @Fam.many_nice_comp
#check @Fam.every_large_base_two_primes
#check @Fam.many_nice_two_primes
-- helpers
#check @Fam.pq_comp
#check @Fam.pq_le_left
#check @Fam.pq_le_right
#check @Fam.two_primeFactors
#check @Fam.six_le_of_two_primeFactors
#check @Fam.mem_primePow_of_two
-- the regression and the prime-power targets
#check @Corollaries.Sites
#check @Corollaries.primePow_sites
#check @Corollaries.every_large_base_of_sites
#check @Corollaries.many_nice_of_sites
#check @Corollaries.every_large_base_primePow
#check @Corollaries.many_nice_primePow
-- axioms
#print axioms Fam.sites_of_comp
#print axioms Fam.sites_FWide
#print axioms Fam.every_large_base_FWide
#print axioms Fam.many_nice_FWide
#print axioms Fam.sites_F3
#print axioms Fam.every_large_base_F3
#print axioms Fam.many_nice_F3
#print axioms Fam.sites_F16
#print axioms Fam.every_large_base_F16
#print axioms Fam.many_nice_F16
#print axioms Fam.every_large_base_comp
#print axioms Fam.many_nice_comp
#print axioms Fam.every_large_base_two_primes
#print axioms Fam.many_nice_two_primes
#print axioms Fam.pq_comp
#print axioms Fam.mem_primePow_of_two
#print axioms Corollaries.primePow_sites
#print axioms Corollaries.every_large_base_of_sites
#print axioms Corollaries.many_nice_of_sites
#print axioms Corollaries.every_large_base_primePow
#print axioms Corollaries.many_nice_primePow

import sys
s=open(sys.argv[1]).read()
a="            IF (MODULO(group_size, ngroups) /= 0) CYCLE\n"
assert s.count(a)==1
s=s.replace(a,a+"            IF (n_l_groups /= test_l_groups .OR. ngroups /= test_group_size) CYCLE\n")
b="      n_grid = ri_rs_kp%ri_rs%n_grid_points\n      n_ranks = ri_rs_kp%ri_rs%para_env%num_pe\n      nt = SIZE(map%slot)\n"
assert s.count(b)==1
s=s.replace(b,"      CALL GET_ENVIRONMENT_VARIABLE('D_LP_TEST_L_GROUPS', test_text)\n      READ (test_text, *) test_l_groups\n      CALL GET_ENVIRONMENT_VARIABLE('D_LP_TEST_GROUP_SIZE', test_text)\n      READ (test_text, *) test_group_size\n"+b)
c="      LOGICAL                                            :: preferred\n"
assert s.count(c)==1
s=s.replace(c,"      CHARACTER(LEN=20) :: test_text\n      INTEGER :: test_l_groups, test_group_size\n"+c)
open(sys.argv[2],"w").write(s)

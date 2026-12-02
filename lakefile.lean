import Lake
open Lake DSL

package SpecMMA

require leancircuit from
  (get_config? leanHardware).getD "../LeanHardware-Translation"

@[default_target]
lean_lib SpecMMA

lean_lib TensorCore where
  globs := #[.andSubmodules `TensorCore]

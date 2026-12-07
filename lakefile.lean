import Lake
open Lake DSL

package SpecMMA

meta if (get_config? leanHardware).isSome then
  require LeanHardware from (get_config? leanHardware).get!
else
  require LeanHardware from git
    "https://github.com/hkust-zhiyao/LeanHardware" @ "main"

@[default_target]
lean_lib SpecMMA

lean_lib TensorCore where
  globs := #[.andSubmodules `TensorCore]

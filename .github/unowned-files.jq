def owned($path): any($owners[0][$author][]?; . as $dir | $path | startswith($dir + "/"));

add // []
| if length == 0 or length != ($count | tonumber) then
    "(the list of changed files is incomplete)"
  else
    .[]
    | select(
        (owned(.filename) or (.status == "added" and (.filename | startswith("mixins/")))) as $allowed
        | (.previous_filename == null or owned(.previous_filename)) as $source_allowed
        | ($allowed and $source_allowed) | not
      )
    | .filename
  end

# List the available commands
default:
    @just --list

# Compile recipes whose PDF is missing or out of date
[no-exit-message]
build:
    #!/usr/bin/env nu
    mkdir output
    let templates_modified = ls templates/*.typ | get modified | math max
    let failures = ls recipes/*.typ
        | insert pdf {|recipe| $"output/($recipe.name | path parse | get stem).pdf" }
        | where {|recipe|
            let source_modified = [$recipe.modified $templates_modified] | math max
            not ($recipe.pdf | path exists) or (ls $recipe.pdf | first | get modified) < $source_modified
        }
        | par-each {|recipe|
            let result = typst compile --root . $recipe.name $recipe.pdf | complete
            print --no-newline $"($recipe.name)\n($result.stderr)"
            $result.exit_code
        }
        | where $it != 0
    if ($failures | is-not-empty) { exit 1 }

# Build, then build again when a recipe or template changes
watch:
    #!/usr/bin/env nu
    try { just build }
    for _ in (watch . --glob "**/*.typ") {
        try { just build }
    }

# Render the README image
hero: build
    typst compile --root . docs/hero.typ docs/hero.png

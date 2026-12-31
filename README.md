# My Recipes

My recipes in [Typst](https://typst.app), compiled to PDF.

![Three compiled recipes: apple tarte tatin, pizza dough, and pierogi](docs/hero.png)

- `recipes/`: one file per recipe
- `templates/`: shared layouts. `recipe.typ` is for general recipes, and `bake.typ` is for doughs by weight.
- `docs/`: the image for this README
- `output/`: compiled PDFs, not in git

## Usage

Install `just`, `nu` (Nushell), and `typst`.

- `just watch`: compile the recipes, then compile again after each change
- `just build`: compile the recipes one time
- `just hero`: compile the recipes, then render the README image

All commands compile only the recipes that are out of date. A template change compiles all recipes.

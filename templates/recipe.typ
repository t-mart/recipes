#let recipe(
  name,
  ingredients,
  instructions,
  description: none,
  servings: none,
  duration: none,
  ingredient-columns: 1,
  notes: none,
  sources: none,
) = {
  set document(title: name)
  set page(paper: "us-letter", margin: 0.6in)
  set text(size: 13pt)
  set par(leading: 0.8em)
  set enum(spacing: 1.1em)
  show regex("\b\d+/\d+\b"): set text(fractions: true)

  let present(value) = value not in (none, "", [])
  let subtitle = (
    description,
    if present(servings) [Serves~#servings],
    duration,
  ).filter(present)

  title()
  if subtitle.len() > 0 {
    subtitle.join([ #sym.dot.c ])
  }

  heading[Ingredients]
  let cells = if type(ingredients) == dictionary {
    ingredients.pairs().map(((group, items)) => {
      heading(level: 2, group)
      list(..items)
    })
  } else {
    let per-column = calc.ceil(ingredients.len() / ingredient-columns)
    ingredients.chunks(per-column).map(items => list(..items))
  }
  grid(
    columns: ingredient-columns,
    column-gutter: 1.5em,
    row-gutter: 1em,
    ..cells,
  )

  heading[Instructions]
  instructions

  if present(notes) {
    heading[Notes]
    notes
  }
  if present(sources) {
    heading[Sources]
    sources
  }
}

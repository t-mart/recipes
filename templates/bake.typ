#let bake(
  name,
  instructions,
  unit: "piece",
  weight: none,
  flour-weight: none,
  counts: (),
  ingredients: (:),
  tenths: (),
  description: none,
  notes: none,
  sources: none,
) = {
  set document(title: name)
  set page(paper: "us-letter", flipped: true, margin: 0.5in)
  set text(size: 12pt)

  assert((weight == none) != (flour-weight == none),
    message: "Specify either weight or flour-weight.")
  let total = ingredients.values().sum()
  let basis = if weight != none [#weight g] else [#flour-weight g bread flour]

  title()
  text(15pt)[#basis per #unit#if description != none [ #sym.dot.c #description]]

  let row(label, ratio, digits) = {
    let grams = if weight != none {
      weight * (ratio / total)
    } else {
      flour-weight * (ratio / 100%)
    }
    (
      label,
      ..counts.map(n => text(30pt, str(calc.round(grams * n, digits: digits)))),
      [#calc.round(ratio / 1%, digits: 1)%],
    )
  }

  {
    table(
      columns: (auto,) + (1fr,) * counts.len() + (auto,),
      align: (x, y) => (if x == 0 { left } else { center }) + horizon,
      inset: (x: 6pt, y: 6pt),
      stroke: 0.5pt + luma(185),
      fill: (x, y) => if y == 0 { luma(225) } else if calc.even(y) { luma(245) },
      table.header(
        [*Ingredient (g)*],
        ..counts.map(n => text(22pt, weight: "bold", str(n))),
        if weight != none [*Baker's %*] else [*Ratio*],
      ),
      ..ingredients.pairs().map(((label, ratio)) => {
        row(label, ratio, if label in tenths { 1 } else { 0 })
      }).flatten(),
      table.hline(stroke: 1pt),
      ..row([*Total*], total, 1),
    )
  }

  if instructions != [] {
    heading[Instructions]
    instructions
  }
  if notes != none {
    heading[Notes]
    notes
  }
  if sources != none {
    heading[Sources]
    sources
  }
}

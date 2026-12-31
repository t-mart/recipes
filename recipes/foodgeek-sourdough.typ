#import "../templates/bake.typ": bake

#let hydration = 2 / 3
#let rye = 25%

#show: bake.with(
  "Foodgeek Master Sourdough Recipe",
  unit: "loaf",
  flour-weight: 300,
  description: [#calc.round(hydration * 100)% hydration],
  counts: (1, 2, 3, 4),
  ingredients: (
    "Bread flour": 100%,
    "Dark rye flour": rye,
    "Fine salt": 2.5%,
    "Sourdough starter": 25%,
    "Water": (100% + rye) * hydration,
  ),
  tenths: ("Fine salt",),
)

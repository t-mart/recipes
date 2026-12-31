#import "../templates/bake.typ": bake

#show: bake.with(
  "Pizza",
  unit: "pizza",
  weight: 460,
  counts: (1, 2, 3, 4, 5, 6),
  ingredients: (
    "Flour": 100%,
    "Water": 62%,
    "Salt": 2.4%,
    "ADY Yeast": 0.2%,
    "EVOO": 2.5%,
  ),
  tenths: ("ADY Yeast",),
  notes: [Makes a roughly 16" pizza. Bake at 500°F (550°F burns too much); let steel heat once temperature is reached.],
)

#set page(width: 1200pt, height: 600pt, margin: 0pt, fill: rgb("#e9dfd0"))

#let sheet(name, x, y, width, angle) = place(
  dx: x,
  dy: y,
  rotate(angle, {
    place(dx: 7pt, dy: 9pt, block(fill: black.transparentize(82%), hide(image("../output/" + name + ".pdf", width: width))))
    block(fill: white, stroke: 0.5pt + luma(190), image("../output/" + name + ".pdf", width: width))
  }),
)

#sheet("apple-tarte-tatin", 60pt, 45pt, 470pt, -5deg)
#sheet("pierogi-ruskie", 670pt, 45pt, 470pt, 5deg)
#sheet("pizza-dough", 290pt, 110pt, 620pt, 0deg)

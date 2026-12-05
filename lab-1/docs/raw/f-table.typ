#import "@preview/rexllent:0.4.1": xlsx-parser

#let f-table(..args) = {
  figure(
  xlsx-parser(
    read(args.named().at("path"), encoding: none),

    sheet-index: args.named().at("sheet-index"),
    selected-cols: args.named().at("columns"),
    parse-header: true,

    parse-formatted-cell: true,

    parse-table-style: false,
    parse-alignment: true,
    parse-stroke: false,
    parse-fill: false,
    parse-font: false,

    stroke: 0.4pt + gray,
    fill: (_, y) => if y == 0 { luma(230) },
  ),
  caption: args.named().at("caption"),
  )
}

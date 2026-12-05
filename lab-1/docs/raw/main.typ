#import "@local/ucheb:0.3.0": bibliography-section, structural-section, ucheb-report

#let report-title = []
#let report-author = "Ахмадеев Данис Русланович"
#let report-reviewer = none /*(
  label: [Проверил:],
  name: [Фамилия И. О.],
  degree: [Учёная степень],
  position: [Должность],
)*/

#let outline-depth = 2
#let sections = (
  assignment: none,
  annotation: none,
  contents: true,
  abbreviations: none,
  introduction: include "sections/00-introduction.typ",
  chapters: (
    include "sections/01-main.typ",
  ),
  conclusion: include "sections/90-conclusion.typ",
  bibliography: path("references.bib"),
)

#set document(
  title: report-title,
  author: report-author,
)

#show: ucheb-report.with(
  faculty: [],
  document-kind: [Лабораторная работа № 1],
  discipline: [Экономика программной инженерии],
  title: report-title,
  author: report-author,
  group: [P3413],
  reviewer: report-reviewer,
  city: [Санкт-Петербург],
  year: datetime.today().year(),
  outline-depth: outline-depth,
  front-matter: (
    assignment: sections.assignment,
    annotation: sections.annotation,
    contents: sections.contents,
    abbreviations: sections.abbreviations,
  ),
)

#if sections.introduction != none {
  structural-section([ЗАДАНИЕ], sections.introduction)
}

#if sections.chapters != none {
  for chapter in sections.chapters {
    if chapter != none {
      chapter
    }
  }
}

#if sections.conclusion != none {
  structural-section([ЗАКЛЮЧЕНИЕ], sections.conclusion)
}

#if sections.bibliography != none {
  bibliography-section(sections.bibliography)
}

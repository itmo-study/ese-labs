#import "/imports.typ": report

#show table.cell.where(y: 0): set text(weight: "bold")
#show table: set text(size: 12pt)

#show: report.with(
  // Титульный лист
  // institution: "Название учреждения", // По умолчанию печатается полное название ИТМО с ведомством.
  title: [], // Обязательно. Для формулы или переноса подойдёт [...].
  author: "Ахмадеев Данис Русланович", // Обязательно. ФИО одной строкой.
  faculty: none, // none убирает факультет вместе с отступом.
  kind: "Лабораторная работа № 3", // Вид и номер работы или none.
  discipline: "Экономика программной инженерии", // Название без кавычек-ёлочек или none.
  group: "P3413", // Обозначение группы или none.
  reviewer: none,
  // city: "Москва", // По умолчанию Санкт-Петербург.
  // year: 2026, // По умолчанию текущий год.

  // Структура документа
  sections: (
    assignment: none, // Для задания укажите include "front-matter/assignment.typ" или [...].
    annotation: none, // Для аннотации укажите include "front-matter/annotation.typ" или [...].
    contents: (depth: 2), // Число уровней. auto — 3, none — скрыть.
    abbreviations: none, // Для списка укажите abbreviation-dictionary из abbreviations.typ.
    introduction: include "sections/00-introduction.typ", // Файл, [...] или none.
    conclusion: include "sections/90-conclusion.typ", // Файл, [...] или none.
    bibliography: none, // auto — references.bib, none — скрыть. Свой файл передайте строкой в path("sources/books.bib").
    appendices: ( // По одному include на приложение, в порядке вывода.
      // include "appendices/measurement-data.typ",
    ),
  ),
)

// Основная часть. Добавляйте главы отдельными строками в нужном порядке.
#include "sections/01-main.typ"
#include "sections/02-costs.typ"

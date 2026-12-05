= ОСНОВНАЯ ЧАСТЬ

В рамках лабораторной работы для расчетов использовались алгоритмы, описанные в лекционном материале.
@ese-slides
@arkhipenkov-lectures-12
@arkhipenkov-lectures-13

В работе исследовался сайт "OZON Фармацевтика" (https://ozonpharm.ru/).

#let my_files = (
  "steps/01-step.typ",
  "steps/02-step.typ",
  "steps/03-step.typ",
  "steps/04-step.typ",
  "steps/05-step.typ",
  "steps/06-step.typ",
  "steps/07-step.typ",
)

#for file_path in my_files {
  include file_path
  
  pagebreak(weak: true) 
}

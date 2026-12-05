= ОСНОВНАЯ ЧАСТЬ

#let my_files = (
  "steps/01-step.typ",
  "steps/02-step.typ",
  "steps/03-step.typ",
  "steps/04-step.typ",
  "steps/05-step.typ",
  "steps/06-step.typ",
  "steps/07-step.typ",
  "steps/08-step.typ",
  "steps/09-step.typ",
)

#for file_path in my_files {
  include file_path
  
  pagebreak(weak: true) 
}

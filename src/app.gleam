import gleam/float
import gleam/list
import lustre
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html

pub type Expense {
  Expense(title: String, description: String, amount: Float)
}

type Model {
  Model(expenses: List(Expense))
}

fn create_init_expenses() -> List(Expense) {
  [
    Expense(title: "title", description: "description", amount: 4.5),
    Expense(title: "title", description: "description", amount: 4.5),
  ]
}

fn init(_args) -> Model {
  Model(expenses: create_init_expenses())
}

type Msg

fn update(model: Model, _msg: Msg) -> Model {
  model
}

fn view(model: Model) -> Element(Msg) {
  element.fragment([
    html.head([], [
      html.script(
        [attribute.src("https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4")],
        "",
      ),
    ]),
    html.section([attribute.class("width-100")], [
      html.h1([attribute.class("text-center mt-16")], [html.text("Expenses")]),
      html.div([attribute.class("width-100 flex justify-center")], [
        expenses_list(model.expenses),
      ]),
    ]),
  ])
}

fn expenses_list(expenses: List(Expense)) -> Element(msg) {
  html.ul(
    [attribute.class("mt-4")],
    list.map(expenses, fn(item) {
      html.li([], [
        html.div([attribute.class("mt-2")], [
          html.h2([], [html.text("Title: " <> item.title)]),
          html.p([], [
            html.text(
              "Description: "
              <> item.description
              <> " Price: "
              <> float.to_string(item.amount),
            ),
          ]),
        ]),
      ])
    }),
  )
}

pub fn main() -> Nil {
  let app = lustre.simple(init, update, view)

  let assert Ok(_) = lustre.start(app, "#app", Nil)

  Nil
}

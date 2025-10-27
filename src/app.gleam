import gleam/int
import lustre
import lustre/attribute
import lustre/element.{type Element}
import lustre/element/html
import lustre/event

// Creating the model of the app, this is where the state structure of the app
// is declare in types
type Model {
  Model(count: Int)
}

// This function initializes the Model of the app
// init init: fn(start_args) -> model,
fn init(_args) -> Model {
  Model(count: 0)
}

// Defines the ways our app state can change
type Msg {
  UserClickIncrement
  UserClickDecrement
}

// This understands the msg and returns a new model with the mutation done
// update update: fn(model, msg) -> model,
fn update(model: Model, msg: Msg) -> Model {
  case msg {
    UserClickIncrement -> Model(count: model.count + 1)
    UserClickDecrement -> Model(count: model.count - 1)
  }
}

// <head>
//   <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
// </head>

// This is the representation of the model in the app
// view view: fn(model) -> Element(Msg),
fn view(model: Model) -> Element(Msg) {
  element.fragment([
    html.head([], [
      html.script(
        [attribute.src("https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4")],
        "",
      ),
    ]),
    html.div([attribute.class("flex justify-center width-100 gap-4 mt-4")], [
      html.button([event.on_click(UserClickDecrement)], [html.text("Decrement")]),
      html.p([], [html.text(int.to_string(model.count))]),
      html.button([event.on_click(UserClickIncrement)], [html.text("Increment")]),
    ]),
  ])
}

pub fn main() -> Nil {
  let app = lustre.simple(init, update, view)

  let assert Ok(_) = lustre.start(app, "#app", Nil)

  Nil
}

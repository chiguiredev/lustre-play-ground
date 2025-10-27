import lustre/attribute
import gleam/int
import lustre
import lustre/element.{type Element}
import lustre/element/html
import lustre/event

// Creating the model of the app, this is where the state structure of the app
// is declare in types
type Model = Int

// This function initializes the Model of the app
// init init: fn(start_args) -> model,
fn init(_args) -> Model {
  0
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
    UserClickIncrement -> model + 1
    UserClickDecrement -> model - 1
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
      html.script([attribute.src("https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4")], ""),
    ]),
    html.div([attribute.class("flex gap-4 width-100 justify-center mt-4")], [
      html.button(
        [event.on_click(UserClickIncrement)],
        [html.text("Increment")]
      ),
      html.p([],
        [html.text(int.to_string(model))]
      ),
      html.button(
        [event.on_click(UserClickDecrement)],
        [html.text("Decrement")]
      )
    ])
  ])
}

pub fn main() -> Nil {
  let app = lustre.simple(init, update, view)

  let assert Ok(_) = lustre.start(app, "#app", Nil)

  Nil
}

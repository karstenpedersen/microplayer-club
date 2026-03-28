import components/layout/dashboard
import lustre

pub fn main() {
  let app = lustre.element(view())
  let assert Ok(_) = lustre.start(app, "#app", Nil)

  Nil
}

pub fn view() {
  dashboard.dashboard([], [
    dashboard.header(),
  ])
}

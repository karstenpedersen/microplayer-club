import components/utils/my_theme_switcher
import glaze/basecoat/button
import glaze/basecoat/sidebar
import lustre/attribute
import lustre/element
import lustre/element/html
import lustre/event

pub fn header() {
  html.header(
    [
      attribute.class(
        "bg-background sticky inset-x-0 top-0 isolate flex shrink-0 items-center gap-2 border-b z-10",
      ),
    ],
    [
      html.div([attribute.class("flex h-14 w-full items-center gap-2 px-4")], [
        button.icon([event.on_click(sidebar.toggle_script)], []),
        my_theme_switcher.my_theme_switcher(),
      ]),
    ],
  )
}

pub fn dashboard(
  attributes: List(attribute.Attribute(a)),
  children: List(element.Element(a)),
) {
  html.div(attributes, [
    sidebar.sidebar("main-nav", [sidebar.left()], [
      sidebar.nav([], [
        sidebar.section([], [
          sidebar.group("Getting started", [
            sidebar.link("#", True, [], [html.text("Playground")]),
            sidebar.link("#", False, [], [html.text("Models")]),
          ]),
        ]),
      ]),
    ]),
    html.main(
      [
        attribute.id("content"),
        attribute.class("h-svh"),
      ],
      [
        html.div([attribute.class("h-svh")], children),
      ],
    ),
  ])
}

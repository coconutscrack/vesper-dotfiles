import app from "ags/gtk4/app"
import style from "./style.scss"
import BarRight from "./widget/BarRight"
import BarBottom from "./widget/BarBottom"
import BarTop from "./widget/BarTop"
import BarLeft from "./widget/BarLeft"
import CornerTopLeft from "./widget/CornerTopLeft"

app.start({
  css: style,
  main() {
    app.get_monitors().map(BarTop)
    app.get_monitors().map(BarRight)
    app.get_monitors().map(BarBottom)
    app.get_monitors().map(BarLeft)
    app.get_monitors().map(CornerTopLeft)
  },
})

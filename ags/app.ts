import app from "ags/gtk4/app"
import style from "./style.scss"
// import BarRight from "./widget/BarRight"
import BarBottom from "./widget/BarBottom"
// import BarTop from "./widget/BarTop"
// import BarLeft from "./widget/BarLeft"
// import CornerTopLeft from "./widget/CornerTopLeft"
// import CornerTopRight from "./widget/CornerTopRight"
// import CornerBottomLeft from "./widget/CornerBottomLeft"
// import CornerBottomRight from "./widget/CornerBottomRight"

app.start({
  css: style,
  main() {
    // app.get_monitors().map(BarTop)
    // app.get_monitors().map(BarRight)
    app.get_monitors().map(BarBottom)
    // app.get_monitors().map(BarLeft)
    // app.get_monitors().map(CornerTopLeft)
    // app.get_monitors().map(CornerTopRight)
    // app.get_monitors().map(CornerBottomLeft)
    // app.get_monitors().map(CornerBottomRight)
  },
})

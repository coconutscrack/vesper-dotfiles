import app from "ags/gtk4/app"
import { Astal, Gtk, Gdk } from "ags/gtk4"

export default function CornerTopLeft(gdkmonitor: Gdk.Monitor) {
  const { LEFT, BOTTOM } = Astal.WindowAnchor

  return (
    <window
      visible
      name="corner-bottom-left"
      class="Corner CornerBottomLeft"
      gdkmonitor={gdkmonitor}
      exclusivity={Astal.Exclusivity.EXCLUSIVE}
      anchor={BOTTOM | LEFT}
      application={app}
      canTarget={false}
    >
      <box canTarget={false} />
    </window>
  )
}

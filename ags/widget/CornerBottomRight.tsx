import app from "ags/gtk4/app"
import { Astal, Gtk, Gdk } from "ags/gtk4"

export default function CornerTopLeft(gdkmonitor: Gdk.Monitor) {
  const { RIGHT, BOTTOM } = Astal.WindowAnchor

  return (
    <window
      visible
      name="corner-bottom-right"
      class="Corner CornerBottomRight"
      gdkmonitor={gdkmonitor}
      exclusivity={Astal.Exclusivity.EXCLUSIVE}
      anchor={BOTTOM | RIGHT}
      application={app}
      canTarget={false}
    >
      <box canTarget={false} />
    </window>
  )
}

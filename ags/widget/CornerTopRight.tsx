import app from "ags/gtk4/app"
import { Astal, Gtk, Gdk } from "ags/gtk4"

export default function CornerTopLeft(gdkmonitor: Gdk.Monitor) {
  const { RIGHT, TOP } = Astal.WindowAnchor

  return (
    <window
      visible
      name="corner-top-right"
      class="Corner CornerTopRight"
      gdkmonitor={gdkmonitor}
      exclusivity={Astal.Exclusivity.EXCLUSIVE}
      anchor={TOP | RIGHT}
      application={app}
      canTarget={false}
    >
      <box canTarget={false} />
    </window>
  )
}

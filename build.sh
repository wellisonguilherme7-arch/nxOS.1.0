#!/usr/bin/env bash
# nx OS: script tudo-em-um. Cria a configuração do sistema e gera a ISO.
# Rode em Debian/Ubuntu com internet (ou deixe o GitHub Actions rodar).
set -euo pipefail
cd "$(dirname "$0")"

echo ">> Criando arquivos de configuração do nx OS..."
mkdir -p 'config/hooks/normal'
cat > 'config/hooks/normal/0100-nxos.hook.chroot' <<'NXOS_EOF_0'
#!/bin/sh
set -e
# Steam (precisa de suporte a 32 bits)
dpkg --add-architecture i386
apt-get update
apt-get install -y steam-installer || echo "Steam nao instalou; instale depois pelo terminal."

# Serviços que ligam sozinhos
systemctl enable NetworkManager lightdm zramswap earlyoom power-profiles-daemon 2>/dev/null || true

# Nome do sistema
echo "nxos" > /etc/hostname
sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="nx OS"/; s/^NAME=.*/NAME="nx OS"/' /etc/os-release || true
NXOS_EOF_0
mkdir -p 'config/includes.chroot/etc/default'
cat > 'config/includes.chroot/etc/default/keyboard' <<'NXOS_EOF_1'
XKBMODEL="pc105"
XKBLAYOUT="br"
NXOS_EOF_1
mkdir -p 'config/includes.chroot/etc/default'
cat > 'config/includes.chroot/etc/default/zramswap' <<'NXOS_EOF_2'
# zram: memória compactada, ótimo para PCs com 2 a 4 GB
ALGO=zstd
PERCENT=50
PRIORITY=100
NXOS_EOF_2
mkdir -p 'config/includes.chroot/etc/skel/.config/autostart'
cat > 'config/includes.chroot/etc/skel/.config/autostart/lxpolkit.desktop' <<'NXOS_EOF_3'
[Desktop Entry]
Type=Application
Name=Autenticação
Exec=lxpolkit
Hidden=false
NXOS_EOF_3
mkdir -p 'config/includes.chroot/etc/skel/.config/autostart'
cat > 'config/includes.chroot/etc/skel/.config/autostart/nm-applet.desktop' <<'NXOS_EOF_4'
[Desktop Entry]
Type=Application
Name=Rede
Exec=nm-applet
Hidden=false
NXOS_EOF_4
mkdir -p 'config/includes.chroot/etc/skel/.config/autostart'
cat > 'config/includes.chroot/etc/skel/.config/autostart/plank.desktop' <<'NXOS_EOF_5'
[Desktop Entry]
Type=Application
Name=Dock
Exec=plank
Hidden=false
NXOS_EOF_5
mkdir -p 'config/includes.chroot/etc/skel/.config/gtk-3.0'
cat > 'config/includes.chroot/etc/skel/.config/gtk-3.0/gtk.css' <<'NXOS_EOF_6'
@define-color theme_selected_bg_color #8AB4F8;
@define-color theme_selected_fg_color #062E6F;
@define-color accent_color #8AB4F8;
button, entry, spinbutton, combobox, popover, menu, tooltip { border-radius: 18px; }
button { padding: 6px 16px; }
NXOS_EOF_6
mkdir -p 'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml'
cat > 'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-desktop.xml' <<'NXOS_EOF_7'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-desktop" version="1.0">
  <property name="backdrop" type="empty"><property name="screen0" type="empty">
    <property name="monitor0" type="empty"><property name="workspace0" type="empty">
      <property name="color-style" type="int" value="0"/>
      <property name="image-style" type="int" value="5"/>
      <property name="last-image" type="string" value="/usr/share/backgrounds/nxos.png"/>
    </property></property>
    <property name="monitorVirtual-1" type="empty"><property name="workspace0" type="empty">
      <property name="color-style" type="int" value="0"/>
      <property name="image-style" type="int" value="5"/>
      <property name="last-image" type="string" value="/usr/share/backgrounds/nxos.png"/>
    </property></property>
    <property name="monitorVirtual1" type="empty"><property name="workspace0" type="empty">
      <property name="color-style" type="int" value="0"/>
      <property name="image-style" type="int" value="5"/>
      <property name="last-image" type="string" value="/usr/share/backgrounds/nxos.png"/>
    </property></property>
    <property name="monitorHDMI-1" type="empty"><property name="workspace0" type="empty">
      <property name="color-style" type="int" value="0"/>
      <property name="image-style" type="int" value="5"/>
      <property name="last-image" type="string" value="/usr/share/backgrounds/nxos.png"/>
    </property></property>
    <property name="monitoreDP-1" type="empty"><property name="workspace0" type="empty">
      <property name="color-style" type="int" value="0"/>
      <property name="image-style" type="int" value="5"/>
      <property name="last-image" type="string" value="/usr/share/backgrounds/nxos.png"/>
    </property></property>
    <property name="monitoreDP1" type="empty"><property name="workspace0" type="empty">
      <property name="color-style" type="int" value="0"/>
      <property name="image-style" type="int" value="5"/>
      <property name="last-image" type="string" value="/usr/share/backgrounds/nxos.png"/>
    </property></property>
    <property name="monitorLVDS-1" type="empty"><property name="workspace0" type="empty">
      <property name="color-style" type="int" value="0"/>
      <property name="image-style" type="int" value="5"/>
      <property name="last-image" type="string" value="/usr/share/backgrounds/nxos.png"/>
    </property></property>
    <property name="monitorLVDS1" type="empty"><property name="workspace0" type="empty">
      <property name="color-style" type="int" value="0"/>
      <property name="image-style" type="int" value="5"/>
      <property name="last-image" type="string" value="/usr/share/backgrounds/nxos.png"/>
    </property></property>
    <property name="monitorVGA-1" type="empty"><property name="workspace0" type="empty">
      <property name="color-style" type="int" value="0"/>
      <property name="image-style" type="int" value="5"/>
      <property name="last-image" type="string" value="/usr/share/backgrounds/nxos.png"/>
    </property></property>
    <property name="monitorDP-1" type="empty"><property name="workspace0" type="empty">
      <property name="color-style" type="int" value="0"/>
      <property name="image-style" type="int" value="5"/>
      <property name="last-image" type="string" value="/usr/share/backgrounds/nxos.png"/>
    </property></property>
  </property></property>
</channel>
NXOS_EOF_7
mkdir -p 'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml'
cat > 'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfce4-keyboard-shortcuts.xml' <<'NXOS_EOF_8'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfce4-keyboard-shortcuts" version="1.0">
  <property name="commands" type="empty">
    <property name="custom" type="empty">
      <property name="override" type="bool" value="true"/>
      <property name="&lt;Super&gt;e" type="string" value="thunar"/>
      <property name="&lt;Super&gt;r" type="string" value="xfce4-appfinder --collapsed"/>
      <property name="&lt;Super&gt;l" type="string" value="xflock4"/>
      <property name="&lt;Super&gt;i" type="string" value="nxos-settings"/>
      <property name="&lt;Super&gt;t" type="string" value="xfce4-terminal"/>
      <property name="&lt;Primary&gt;&lt;Shift&gt;Escape" type="string" value="xfce4-taskmanager"/>
      <property name="&lt;Primary&gt;&lt;Alt&gt;Delete" type="string" value="xfce4-session-logout"/>
      <property name="Print" type="string" value="xfce4-screenshooter -f"/>
      <property name="&lt;Alt&gt;Print" type="string" value="xfce4-screenshooter -w"/>
      <property name="&lt;Shift&gt;&lt;Super&gt;s" type="string" value="xfce4-screenshooter -r"/>
    </property>
  </property>
  <property name="xfwm4" type="empty">
    <property name="custom" type="empty">
      <property name="override" type="bool" value="true"/>
      <property name="&lt;Alt&gt;Tab" type="string" value="cycle_windows_key"/>
      <property name="&lt;Alt&gt;&lt;Shift&gt;Tab" type="string" value="cycle_reverse_windows_key"/>
      <property name="&lt;Alt&gt;F4" type="string" value="close_window_key"/>
      <property name="&lt;Super&gt;d" type="string" value="show_desktop_key"/>
      <property name="&lt;Super&gt;Left" type="string" value="tile_left_key"/>
      <property name="&lt;Super&gt;Right" type="string" value="tile_right_key"/>
      <property name="&lt;Super&gt;Up" type="string" value="maximize_window_key"/>
      <property name="&lt;Super&gt;Down" type="string" value="hide_window_key"/>
      <property name="&lt;Super&gt;m" type="string" value="hide_window_key"/>
      <property name="F11" type="string" value="fullscreen_key"/>
    </property>
  </property>
</channel>
NXOS_EOF_8
mkdir -p 'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml'
cat > 'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xfwm4.xml' <<'NXOS_EOF_9'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xfwm4" version="1.0">
  <property name="general" type="empty">
    <property name="use_compositing" type="bool" value="true"/>
    <property name="theme" type="string" value="Default"/>
    <property name="snap_to_windows" type="bool" value="true"/>
    <property name="tile_on_move" type="bool" value="true"/>
  </property>
</channel>
NXOS_EOF_9
mkdir -p 'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml'
cat > 'config/includes.chroot/etc/skel/.config/xfce4/xfconf/xfce-perchannel-xml/xsettings.xml' <<'NXOS_EOF_10'
<?xml version="1.0" encoding="UTF-8"?>
<channel name="xsettings" version="1.0">
  <property name="Net" type="empty">
    <property name="ThemeName" type="string" value="Adwaita"/>
    <property name="IconThemeName" type="string" value="Papirus"/>
  </property>
  <property name="Gtk" type="empty">
    <property name="FontName" type="string" value="Noto Sans 10"/>
  </property>
</channel>
NXOS_EOF_10
mkdir -p 'config/includes.chroot/etc/sysctl.d'
cat > 'config/includes.chroot/etc/sysctl.d/99-nxos.conf' <<'NXOS_EOF_11'
# Ajustes para pouca RAM
vm.swappiness=60
vm.vfs_cache_pressure=50
vm.page-cluster=0
NXOS_EOF_11
mkdir -p 'config/includes.chroot/usr/local/bin'
cat > 'config/includes.chroot/usr/local/bin/nxos-settings' <<'NXOS_EOF_12'
#!/usr/bin/env python3
"""Configurações do nx OS: Wi-Fi, Som, Data e hora, Personalização, Desempenho."""
import json
import os
import re
import subprocess
import threading

import gi

gi.require_version("Gtk", "3.0")
from gi.repository import GLib, Gtk  # noqa: E402

HOME = os.path.expanduser("~")
CSS_PATH = os.path.join(HOME, ".config/gtk-3.0/gtk.css")
CFG_PATH = os.path.join(HOME, ".config/nxos/settings.json")
AUTOSTART_PLANK = os.path.join(HOME, ".config/autostart/plank.desktop")


# ---------------------------------------------------------------- utilidades
def sh(cmd, timeout=40):
    """Roda um comando e devolve (código, texto)."""
    try:
        r = subprocess.run(cmd, capture_output=True, text=True, timeout=timeout)
        return r.returncode, (r.stdout + r.stderr).strip()
    except Exception as e:  # comando não existe, timeout etc.
        return 1, str(e)


def bg(work, done=None):
    """Executa work() numa thread e chama done(resultado) na interface."""
    def run():
        res = work()
        if done:
            GLib.idle_add(done, res)
    threading.Thread(target=run, daemon=True).start()


def load_cfg():
    try:
        with open(CFG_PATH) as f:
            return json.load(f)
    except Exception:
        return {"accent": "#8AB4F8", "radius": 18}


def save_cfg(cfg):
    os.makedirs(os.path.dirname(CFG_PATH), exist_ok=True)
    with open(CFG_PATH, "w") as f:
        json.dump(cfg, f)


def apply_css(cfg):
    accent, radius = cfg["accent"], int(cfg["radius"])
    css = (
        f"@define-color theme_selected_bg_color {accent};\n"
        f"@define-color theme_selected_fg_color #062E6F;\n"
        f"@define-color accent_color {accent};\n"
        "button, entry, spinbutton, combobox, popover, menu, tooltip "
        f"{{ border-radius: {radius}px; }}\n"
    )
    os.makedirs(os.path.dirname(CSS_PATH), exist_ok=True)
    with open(CSS_PATH, "w") as f:
        f.write(css)


def xfconf_get(channel, prop):
    code, out = sh(["xfconf-query", "-c", channel, "-p", prop])
    return out if code == 0 else None


def xfconf_set(channel, prop, value, vtype="string"):
    sh(["xfconf-query", "-c", channel, "-p", prop, "-n", "-t", vtype, "-s", str(value)])
    sh(["xfconf-query", "-c", channel, "-p", prop, "-s", str(value)])


def page(title):
    box = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=14)
    box.set_border_width(24)
    lbl = Gtk.Label(xalign=0)
    lbl.set_markup(f"<span size='x-large' weight='bold'>{title}</span>")
    box.pack_start(lbl, False, False, 0)
    return box


def row(text, widget):
    r = Gtk.Box(spacing=12)
    r.pack_start(Gtk.Label(label=text, xalign=0), True, True, 0)
    r.pack_end(widget, False, False, 0)
    return r


def msg(parent, text, kind=Gtk.MessageType.INFO):
    d = Gtk.MessageDialog(transient_for=parent, modal=True, message_type=kind,
                          buttons=Gtk.ButtonsType.OK, text=text)
    d.run()
    d.destroy()


# ---------------------------------------------------------------------- Wi-Fi
class WifiPage(Gtk.Box):
    def __init__(self, win):
        super().__init__(orientation=Gtk.Orientation.VERTICAL)
        self.win = win
        box = page("Wi-Fi")
        self.pack_start(box, True, True, 0)

        self.switch = Gtk.Switch()
        self.switch.connect("state-set", self.on_toggle)
        box.pack_start(row("Wi-Fi ligado", self.switch), False, False, 0)

        self.status = Gtk.Label(xalign=0)
        box.pack_start(self.status, False, False, 0)

        btn = Gtk.Button(label="Procurar redes")
        btn.connect("clicked", lambda *_: self.scan())
        box.pack_start(btn, False, False, 0)

        self.list = Gtk.ListBox()
        self.list.connect("row-activated", self.on_row)
        sw = Gtk.ScrolledWindow()
        sw.set_vexpand(True)
        sw.add(self.list)
        box.pack_start(sw, True, True, 0)
        box.pack_start(Gtk.Label(label="Clique numa rede para conectar.", xalign=0),
                       False, False, 0)
        self.refresh_state()
        self.scan()

    def refresh_state(self):
        _, out = sh(["nmcli", "radio", "wifi"])
        self._silent = True
        self.switch.set_active(out.strip() == "enabled")
        self._silent = False
        _, con = sh(["nmcli", "-t", "-f", "ACTIVE,SSID", "dev", "wifi"])
        active = [l.split(":", 1)[1] for l in con.splitlines() if l.startswith("yes:")]
        self.status.set_text("Conectado a: " + active[0] if active else "Sem conexão Wi-Fi")

    def on_toggle(self, sw, state):
        if getattr(self, "_silent", False):
            return False
        sh(["nmcli", "radio", "wifi", "on" if state else "off"])
        GLib.timeout_add_seconds(2, lambda: (self.scan(), False)[1])
        return False

    def scan(self):
        self.status.set_text("Procurando redes...")

        def work():
            sh(["nmcli", "dev", "wifi", "rescan"], timeout=15)
            _, out = sh(["nmcli", "-t", "-f", "SSID,SIGNAL,SECURITY", "dev", "wifi", "list"])
            _, saved = sh(["nmcli", "-t", "-f", "NAME", "con", "show"])
            return out, saved.splitlines()

        def done(res):
            out, saved = res
            for child in self.list.get_children():
                self.list.remove(child)
            seen = set()
            for line in out.splitlines():
                parts = re.split(r"(?<!\\):", line)
                if len(parts) < 3 or not parts[0]:
                    continue
                ssid = parts[0].replace("\\:", ":")
                if ssid in seen:
                    continue
                seen.add(ssid)
                secure = parts[2].strip() not in ("", "--")
                r = Gtk.ListBoxRow()
                r.ssid, r.secure, r.saved = ssid, secure, ssid in saved
                text = f"{ssid}    {parts[1]}%" + ("    🔒" if secure else "")
                if r.saved:
                    text += "    (salva)"
                r.add(Gtk.Label(label=text, xalign=0, margin=8))
                self.list.add(r)
            self.list.show_all()
            self.refresh_state()

        bg(work, done)

    def on_row(self, _lb, r):
        pw = None
        if r.secure and not r.saved:
            d = Gtk.Dialog(title=f"Senha de {r.ssid}", transient_for=self.win, modal=True)
            d.add_buttons("Cancelar", Gtk.ResponseType.CANCEL, "Conectar", Gtk.ResponseType.OK)
            entry = Gtk.Entry(visibility=False, activates_default=True)
            entry.set_margin_start(16)
            entry.set_margin_end(16)
            entry.set_margin_top(16)
            entry.set_margin_bottom(16)
            d.get_content_area().add(entry)
            d.set_default_response(Gtk.ResponseType.OK)
            d.show_all()
            resp = d.run()
            pw = entry.get_text()
            d.destroy()
            if resp != Gtk.ResponseType.OK:
                return
        self.status.set_text(f"Conectando a {r.ssid}...")
        cmd = ["nmcli", "dev", "wifi", "connect", r.ssid]
        if pw:
            cmd += ["password", pw]
        bg(lambda: sh(cmd, timeout=45), lambda res: (self.refresh_state(), self.scan(),
                                                      msg(self.win, "Não foi possível conectar.\n" + res[1],
                                                          Gtk.MessageType.ERROR) if res[0] else None))


# ------------------------------------------------------------------------ Som
class SoundPage(Gtk.Box):
    SINK, SRC = "@DEFAULT_AUDIO_SINK@", "@DEFAULT_AUDIO_SOURCE@"

    def __init__(self, win):
        super().__init__(orientation=Gtk.Orientation.VERTICAL)
        box = page("Som")
        self.pack_start(box, True, True, 0)
        self._loading = True

        self.out_scale = Gtk.Scale.new_with_range(Gtk.Orientation.HORIZONTAL, 0, 100, 1)
        self.out_scale.set_size_request(260, -1)
        self.out_scale.connect("value-changed", lambda s: self.set_vol(self.SINK, s))
        box.pack_start(row("Volume de saída", self.out_scale), False, False, 0)

        self.mute = Gtk.Switch()
        self.mute.connect("state-set", lambda s, st: self.set_mute(self.SINK, st))
        box.pack_start(row("Silenciar", self.mute), False, False, 0)

        self.sinks = Gtk.ComboBoxText()
        self.sinks.connect("changed", self.on_sink)
        box.pack_start(row("Dispositivo de saída", self.sinks), False, False, 0)

        self.in_scale = Gtk.Scale.new_with_range(Gtk.Orientation.HORIZONTAL, 0, 100, 1)
        self.in_scale.set_size_request(260, -1)
        self.in_scale.connect("value-changed", lambda s: self.set_vol(self.SRC, s))
        box.pack_start(row("Volume do microfone", self.in_scale), False, False, 0)

        mixer = Gtk.Button(label="Mixer avançado (volume por aplicativo)")
        mixer.connect("clicked", lambda *_: subprocess.Popen(["pavucontrol"]))
        box.pack_start(mixer, False, False, 0)
        self.reload()

    def get_vol(self, target):
        _, out = sh(["wpctl", "get-volume", target])
        m = re.search(r"([0-9.]+)", out)
        return (float(m.group(1)) * 100 if m else 0), "MUTED" in out

    def reload(self):
        self._loading = True
        vol, muted = self.get_vol(self.SINK)
        self.out_scale.set_value(min(vol, 100))
        self.mute.set_active(muted)
        self.in_scale.set_value(min(self.get_vol(self.SRC)[0], 100))
        _, default = sh(["pactl", "get-default-sink"])
        _, out = sh(["pactl", "list", "short", "sinks"])
        self.sinks.remove_all()
        self.sink_names = []
        for line in out.splitlines():
            cols = line.split("\t")
            if len(cols) > 1:
                self.sink_names.append(cols[1])
                self.sinks.append_text(cols[1])
                if cols[1] == default:
                    self.sinks.set_active(len(self.sink_names) - 1)
        self._loading = False

    def set_vol(self, target, scale):
        if not self._loading:
            sh(["wpctl", "set-volume", target, f"{scale.get_value() / 100:.2f}"])

    def set_mute(self, target, state):
        if not self._loading:
            sh(["wpctl", "set-mute", target, "1" if state else "0"])
        return False

    def on_sink(self, combo):
        i = combo.get_active()
        if not self._loading and 0 <= i < len(self.sink_names):
            sh(["pactl", "set-default-sink", self.sink_names[i]])


# --------------------------------------------------------------- Data e hora
class TimePage(Gtk.Box):
    def __init__(self, win):
        super().__init__(orientation=Gtk.Orientation.VERTICAL)
        self.win = win
        box = page("Data e hora")
        self.pack_start(box, True, True, 0)
        self._loading = True

        self.now = Gtk.Label()
        self.now.set_markup("<span size='xx-large'>--:--:--</span>")
        box.pack_start(self.now, False, False, 0)
        GLib.timeout_add_seconds(1, self.tick)
        self.tick()

        self.ntp = Gtk.Switch()
        self.ntp.connect("state-set", self.on_ntp)
        box.pack_start(row("Acertar data e hora automaticamente (internet)", self.ntp), False, False, 0)

        self.tz = Gtk.ComboBoxText()
        _, zones = sh(["timedatectl", "list-timezones"])
        _, current = sh(["timedatectl", "show", "-p", "Timezone", "--value"])
        for i, z in enumerate(zones.splitlines()):
            self.tz.append_text(z)
            if z == current:
                self.tz.set_active(i)
        self.tz.connect("changed", self.on_tz)
        box.pack_start(row("Fuso horário", self.tz), False, False, 0)

        self.cal = Gtk.Calendar()
        box.pack_start(self.cal, False, False, 0)
        t = Gtk.Box(spacing=6)
        self.hh = Gtk.SpinButton.new_with_range(0, 23, 1)
        self.mm = Gtk.SpinButton.new_with_range(0, 59, 1)
        t.pack_start(Gtk.Label(label="Hora:"), False, False, 0)
        t.pack_start(self.hh, False, False, 0)
        t.pack_start(Gtk.Label(label=":"), False, False, 0)
        t.pack_start(self.mm, False, False, 0)
        apply_btn = Gtk.Button(label="Aplicar data e hora")
        apply_btn.connect("clicked", self.on_apply)
        t.pack_end(apply_btn, False, False, 0)
        box.pack_start(t, False, False, 0)
        self.manual = [self.cal, self.hh, self.mm, apply_btn]

        _, ntp = sh(["timedatectl", "show", "-p", "NTP", "--value"])
        self.ntp.set_active(ntp.strip() == "yes")
        self.update_manual()
        self._loading = False

    def tick(self):
        _, out = sh(["date", "+%d/%m/%Y   %H:%M:%S"])
        self.now.set_markup(f"<span size='xx-large'>{out}</span>")
        return True

    def update_manual(self):
        for w in self.manual:
            w.set_sensitive(not self.ntp.get_active())

    def on_ntp(self, sw, state):
        if not self._loading:
            sh(["pkexec", "timedatectl", "set-ntp", "true" if state else "false"])
        self._loading_ntp = state
        GLib.idle_add(self.update_manual)
        return False

    def on_tz(self, combo):
        if self._loading:
            return
        z = combo.get_active_text()
        if z:
            sh(["pkexec", "timedatectl", "set-timezone", z])

    def on_apply(self, *_):
        y, m, d = self.cal.get_date()  # mês começa em 0
        stamp = f"{y:04d}-{m + 1:02d}-{d:02d} {int(self.hh.get_value()):02d}:{int(self.mm.get_value()):02d}:00"
        code, out = sh(["pkexec", "timedatectl", "set-time", stamp])
        msg(self.win, "Data e hora atualizadas." if code == 0 else "Não foi possível alterar:\n" + out,
            Gtk.MessageType.INFO if code == 0 else Gtk.MessageType.ERROR)


# ------------------------------------------------------------- Personalização
class StylePage(Gtk.Box):
    def __init__(self, win):
        super().__init__(orientation=Gtk.Orientation.VERTICAL)
        box = page("Personalização")
        sw = Gtk.ScrolledWindow()
        sw.add(box)
        self.pack_start(sw, True, True, 0)
        self.cfg = load_cfg()
        self._loading = True

        dark = Gtk.Switch()
        dark.set_active((xfconf_get("xsettings", "/Net/ThemeName") or "").endswith("dark"))
        dark.connect("state-set", self.on_dark)
        box.pack_start(row("Modo escuro", dark), False, False, 0)

        cb = Gtk.ColorButton()
        rgba = cb.get_rgba()
        rgba.parse(self.cfg["accent"])
        cb.set_rgba(rgba)
        cb.connect("color-set", self.on_accent)
        box.pack_start(row("Cor de destaque", cb), False, False, 0)

        rad = Gtk.Scale.new_with_range(Gtk.Orientation.HORIZONTAL, 0, 24, 1)
        rad.set_size_request(220, -1)
        rad.set_value(self.cfg["radius"])
        rad.connect("value-changed", self.on_radius)
        box.pack_start(row("Arredondamento dos cantos", rad), False, False, 0)

        icons = Gtk.ComboBoxText()
        cur = xfconf_get("xsettings", "/Net/IconThemeName") or "Papirus"
        for n in ("Papirus", "Papirus-Dark", "Adwaita"):
            if os.path.isdir(f"/usr/share/icons/{n}"):
                icons.append_text(n)
                if n == cur:
                    icons.set_active(icons.get_model().iter_n_children(None) - 1)
        icons.connect("changed", lambda c: xfconf_set("xsettings", "/Net/IconThemeName", c.get_active_text()))
        box.pack_start(row("Ícones", icons), False, False, 0)

        size = Gtk.SpinButton.new_with_range(8, 18, 1)
        m = re.search(r"(\d+)\s*$", xfconf_get("xsettings", "/Gtk/FontName") or "Noto Sans 10")
        size.set_value(int(m.group(1)) if m else 10)
        size.connect("value-changed", lambda s: xfconf_set(
            "xsettings", "/Gtk/FontName", f"Noto Sans {int(s.get_value())}"))
        box.pack_start(row("Tamanho da fonte", size), False, False, 0)

        wall = Gtk.FileChooserButton(title="Escolha uma imagem")
        flt = Gtk.FileFilter()
        flt.add_mime_type("image/*")
        wall.set_filter(flt)
        wall.connect("file-set", self.on_wall)
        box.pack_start(row("Papel de parede", wall), False, False, 0)

        comp = Gtk.Switch()
        comp.set_active(xfconf_get("xfwm4", "/general/use_compositing") != "false")
        comp.connect("state-set", lambda s, st: (xfconf_set(
            "xfwm4", "/general/use_compositing", "true" if st else "false", "bool"), False)[1])
        box.pack_start(row("Efeitos e transparência (desligue em PCs fracos)", comp), False, False, 0)

        dock = Gtk.Switch()
        dock.set_active(os.path.exists(AUTOSTART_PLANK) and "Hidden=false" in open(AUTOSTART_PLANK).read())
        dock.connect("state-set", self.on_dock)
        box.pack_start(row("Dock na parte de baixo", dock), False, False, 0)
        self._loading = False

    def on_dark(self, sw, state):
        xfconf_set("xsettings", "/Net/ThemeName", "Adwaita-dark" if state else "Adwaita")
        return False

    def on_accent(self, btn):
        c = btn.get_rgba()
        self.cfg["accent"] = "#%02x%02x%02x" % (int(c.red * 255), int(c.green * 255), int(c.blue * 255))
        save_cfg(self.cfg)
        apply_css(self.cfg)

    def on_radius(self, scale):
        if not self._loading:
            self.cfg["radius"] = int(scale.get_value())
            save_cfg(self.cfg)
            apply_css(self.cfg)

    def on_wall(self, chooser):
        path = chooser.get_filename()
        _, props = sh(["xfconf-query", "-c", "xfce4-desktop", "-l"])
        for p in props.splitlines():
            if p.endswith("/last-image"):
                sh(["xfconf-query", "-c", "xfce4-desktop", "-p", p, "-s", path])

    def on_dock(self, sw, state):
        os.makedirs(os.path.dirname(AUTOSTART_PLANK), exist_ok=True)
        with open(AUTOSTART_PLANK, "w") as f:
            f.write("[Desktop Entry]\nType=Application\nName=Dock\nExec=plank\n"
                    f"Hidden={'false' if state else 'true'}\n")
        if state:
            subprocess.Popen(["plank"])
        else:
            sh(["pkill", "plank"])
        return False


# ----------------------------------------------------------------- Desempenho
class PerfPage(Gtk.Box):
    def __init__(self, win):
        super().__init__(orientation=Gtk.Orientation.VERTICAL)
        self.win = win
        box = page("Desempenho")
        sw = Gtk.ScrolledWindow()
        sw.add(box)
        self.pack_start(sw, True, True, 0)
        self._loading = True

        self.ram = Gtk.Label(xalign=0)
        box.pack_start(self.ram, False, False, 0)
        GLib.timeout_add_seconds(3, self.update_ram)
        self.update_ram()

        prof = Gtk.ComboBoxText()
        self.profiles = {"Economia": "power-saver", "Equilibrado": "balanced", "Desempenho": "performance"}
        _, cur = sh(["powerprofilesctl", "get"])
        for i, (label, key) in enumerate(self.profiles.items()):
            prof.append_text(label)
            if key == cur.strip():
                prof.set_active(i)
        prof.connect("changed", lambda c: sh(["powerprofilesctl", "set", self.profiles[c.get_active_text()]]))
        box.pack_start(row("Perfil de energia", prof), False, False, 0)

        swap = Gtk.Scale.new_with_range(Gtk.Orientation.HORIZONTAL, 0, 100, 5)
        swap.set_size_request(220, -1)
        _, cur = sh(["sysctl", "-n", "vm.swappiness"])
        swap.set_value(int(cur) if cur.strip().isdigit() else 60)
        swap.connect("button-release-event", self.on_swap)
        box.pack_start(row("Uso do swap (swappiness)", swap), False, False, 0)

        box.pack_start(self.service_switch("Memória compactada (zram) — ótimo para pouca RAM", "zramswap"),
                       False, False, 0)
        box.pack_start(self.service_switch("Proteção contra travamento por falta de RAM (earlyoom)", "earlyoom"),
                       False, False, 0)

        game = Gtk.Switch()
        game.connect("state-set", self.on_game)
        box.pack_start(row("Modo Jogo (desliga efeitos e usa desempenho máximo)", game), False, False, 0)

        startup = Gtk.Button(label="Programas que iniciam com o sistema")
        startup.connect("clicked", lambda *_: subprocess.Popen(["xfce4-session-settings"]))
        box.pack_start(startup, False, False, 0)
        tm = Gtk.Button(label="Abrir gerenciador de tarefas")
        tm.connect("clicked", lambda *_: subprocess.Popen(["xfce4-taskmanager"]))
        box.pack_start(tm, False, False, 0)
        self._loading = False

    def update_ram(self):
        info = {}
        try:
            for line in open("/proc/meminfo"):
                k, v = line.split(":")
                info[k] = int(v.split()[0])
            total = info["MemTotal"] / 1024
            used = total - info["MemAvailable"] / 1024
            self.ram.set_text(f"Memória em uso: {used:.0f} MB de {total:.0f} MB")
        except Exception:
            self.ram.set_text("Memória: indisponível")
        return True

    def service_switch(self, text, unit):
        s = Gtk.Switch()
        s.set_active(sh(["systemctl", "is-active", unit])[1].strip() == "active")

        def toggle(sw, state):
            if not self._loading:
                cmd = ["enable", "--now"] if state else ["disable", "--now"]
                code, out = sh(["pkexec", "systemctl"] + cmd + [unit])
                if code:
                    msg(self.win, f"Não foi possível alterar {unit}:\n{out}", Gtk.MessageType.ERROR)
            return False
        s.connect("state-set", toggle)
        return row(text, s)

    def on_swap(self, scale, _ev):
        v = int(scale.get_value())
        sh(["pkexec", "sh", "-c",
            f"sysctl -w vm.swappiness={v} && echo vm.swappiness={v} > /etc/sysctl.d/99-nxos-swappiness.conf"])
        return False

    def on_game(self, sw, state):
        if not self._loading:
            xfconf_set("xfwm4", "/general/use_compositing", "false" if state else "true", "bool")
            sh(["powerprofilesctl", "set", "performance" if state else "balanced"])
        return False


# ---------------------------------------------------------------------- Sobre
class AboutPage(Gtk.Box):
    def __init__(self, win):
        super().__init__(orientation=Gtk.Orientation.VERTICAL)
        box = page("Sobre o nx OS")
        self.pack_start(box, True, True, 0)
        _, kernel = sh(["uname", "-r"])
        _, host = sh(["hostname"])
        for t in ("nx OS — leve, bonito e baseado em Linux", f"Kernel: {kernel}", f"Computador: {host}"):
            box.pack_start(Gtk.Label(label=t, xalign=0), False, False, 0)


# ------------------------------------------------------------------ Janela
class SettingsWindow(Gtk.Window):
    def __init__(self):
        super().__init__(title="Configurações do nx OS")
        self.set_default_size(900, 620)
        apply_css(load_cfg())
        stack = Gtk.Stack()
        stack.set_transition_type(Gtk.StackTransitionType.CROSSFADE)
        for name, title, cls in (
            ("wifi", "Wi-Fi", WifiPage), ("som", "Som", SoundPage),
            ("hora", "Data e hora", TimePage), ("estilo", "Personalização", StylePage),
            ("perf", "Desempenho", PerfPage), ("sobre", "Sobre", AboutPage),
        ):
            stack.add_titled(cls(self), name, title)
        side = Gtk.StackSidebar()
        side.set_stack(stack)
        box = Gtk.Box()
        box.pack_start(side, False, False, 0)
        box.pack_start(Gtk.Separator(orientation=Gtk.Orientation.VERTICAL), False, False, 0)
        box.pack_start(stack, True, True, 0)
        self.add(box)


if __name__ == "__main__":
    win = SettingsWindow()
    win.connect("destroy", Gtk.main_quit)
    win.show_all()
    Gtk.main()
NXOS_EOF_12
mkdir -p 'config/includes.chroot/usr/share/applications'
cat > 'config/includes.chroot/usr/share/applications/nxos-settings.desktop' <<'NXOS_EOF_13'
[Desktop Entry]
Type=Application
Name=Configurações do nx OS
Comment=Wi-Fi, som, data e hora, personalização e desempenho
Exec=nxos-settings
Icon=preferences-system
Categories=Settings;System;
NXOS_EOF_13
mkdir -p 'config/package-lists'
cat > 'config/package-lists/nxos.list.chroot' <<'NXOS_EOF_14'
# --- Base e desktop leve ---
task-xfce-desktop
xfce4
xfce4-terminal
xfce4-taskmanager
xfce4-screenshooter
xfce4-pulseaudio-plugin
xfce4-power-manager
thunar
lightdm
plank
lxpolkit
pkexec
polkitd
# --- Rede, áudio, hora ---
network-manager
network-manager-gnome
pipewire
pipewire-pulse
wireplumber
pulseaudio-utils
pavucontrol
systemd-timesyncd
# --- Visual ---
gnome-themes-extra
papirus-icon-theme
fonts-noto
fonts-noto-color-emoji
# --- Apps ---
firefox-esr
firefox-esr-l10n-pt-br
libreoffice-writer
libreoffice-calc
libreoffice-impress
libreoffice-gtk3
libreoffice-l10n-pt-br
mpv
# --- Desempenho ---
zram-tools
earlyoom
gamemode
power-profiles-daemon
preload
# --- Jogos (Steam é instalado no hook) ---
mesa-vulkan-drivers
libgl1-mesa-dri
firmware-linux
firmware-misc-nonfree
firmware-iwlwifi
firmware-realtek
firmware-atheros
firmware-amd-graphics
# --- App de configurações do nx OS ---
python3
python3-gi
gir1.2-gtk-3.0
# --- Instalador gráfico e sistema live ---
calamares
calamares-settings-debian
live-boot
live-config
NXOS_EOF_14
chmod +x config/hooks/normal/*.hook.chroot config/includes.chroot/usr/local/bin/nxos-settings

# Papel de parede (gerado em Python puro, sem bibliotecas extras)
mkdir -p config/includes.chroot/usr/share/backgrounds
python3 - <<'NXOS_WALL'
import zlib, struct, math
W, H = 1280, 720
blobs = [(0.12*W, 0.95*H, 0.45*W, (138,180,248), 0.55),
         (0.80*W, 0.05*H, 0.50*W, (255,170,200), 0.45),
         (0.85*W, 0.85*H, 0.40*W, (100,220,180), 0.35)]
raw = bytearray()
for y in range(H):
    raw.append(0)
    t = y / H
    br, bg, bb = 44*(1-t)+150*t, 62*(1-t)+110*t, 120*(1-t)+190*t
    for x in range(W):
        r, g, b = br, bg, bb
        for cx, cy, rad, col, a in blobs:
            w = a * math.exp(-(((x-cx)**2 + (y-cy)**2) / (rad*rad)))
            r += (col[0]-r)*w; g += (col[1]-g)*w; b += (col[2]-b)*w
        raw += bytes((int(r), int(g), int(b)))
def chunk(tag, data):
    c = struct.pack(">I", len(data)) + tag + data
    return c + struct.pack(">I", zlib.crc32(tag + data) & 0xffffffff)
png = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", W, H, 8, 2, 0, 0, 0)) \
      + chunk(b"IDAT", zlib.compress(bytes(raw), 9)) + chunk(b"IEND", b"")
open("config/includes.chroot/usr/share/backgrounds/nxos.png", "wb").write(png)
NXOS_WALL

if [ "${NXOS_SETUP_ONLY:-}" = "1" ]; then echo "Configuração criada."; exit 0; fi


SUDO=""
if [ "$(id -u)" != "0" ]; then SUDO="sudo"; fi

$SUDO apt-get update
$SUDO apt-get install -y live-build debian-archive-keyring

chmod +x config/hooks/normal/*.hook.chroot config/includes.chroot/usr/local/bin/nxos-settings 2>/dev/null || true
$SUDO lb clean 2>/dev/null || true

# Mantém o config/ que já existe (listas de pacotes, hooks, arquivos do sistema)
lb config \
  --distribution trixie \
  --architectures amd64 \
  --archive-areas "main contrib non-free non-free-firmware" \
  --apt-recommends false \
  --debian-installer none \
  --binary-images iso-hybrid \
  --bootloaders "grub-efi,syslinux" \
  --iso-application "nx OS" \
  --iso-volume "nxOS" \
  --bootappend-live "boot=live components quiet splash locales=pt_BR.UTF-8 keyboard-layouts=br timezone=America/Sao_Paulo"

$SUDO lb build 2>&1 | tee build.log
echo "Pronto! Procure o arquivo .iso nesta pasta."

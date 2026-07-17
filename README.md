# FlexBoard

FlexBoard is a compact floating virtual keyboard for Linux. It is written in
Python and GTK 3 and sends real keyboard events through Linux `uinput`.

FlexBoard includes English and Russian layouts, sticky modifiers, a numeric
row, emoji insertion, configurable color and opacity, a text-editor shortcut,
and a shortcut for the desktop screenshot tool.

Color and opacity are changed directly from the keyboard header. The `↺`
button in the same header switches the keyboard between Russian and English.

![FlexBoard with expanded header controls](assets/flexboard-screenshot.png)

## Compatibility

The current version targets Linux desktops with X11 or XWayland. It has been
tested on Ubuntu with GNOME. The application explicitly uses the X11 GTK
backend, so a pure Wayland session without XWayland is not supported yet.

## Installation on Ubuntu Desktop

```bash
git clone https://github.com/saurongit/flexboard.git
cd flexboard
sudo apt install python3-uinput
./install.sh
```

Python, GTK 3 and PyGObject are already included in a standard Ubuntu Desktop
installation. `python3-uinput` is normally the only additional runtime package.

On a minimal Debian-based installation, install the missing base components if
the installer asks for them:

```bash
sudo apt install python3 python3-gi gir1.2-gtk-3.0 python3-uinput
```

`libnotify-bin` and `desktop-file-utils` are optional helpers, not required for
the keyboard itself.

### Allow virtual keyboard input

If `install.sh` reports that `/dev/uinput` is not writable, run:

```bash
sudo install -Dm644 packaging/99-uinput.rules /etc/udev/rules.d/99-uinput.rules
sudo install -Dm644 packaging/uinput.conf /etc/modules-load.d/uinput.conf
sudo modprobe uinput
sudo usermod -aG input "$USER"
sudo udevadm control --reload-rules
sudo udevadm trigger --name-match=uinput
```

Then log out and back in. Membership in the `input` group grants access to
input devices, so only add trusted users.

Then launch **FlexBoard** from the application menu or run:

```bash
~/.local/bin/flexboard
```

The installer copies only user files. It does not run `sudo` and does not
change system configuration.

## Header controls

- `☰` shows or hides the extended header controls.
- `+` and `−` change opacity; the number between them shows its current value.
- `Change Background` changes the keyboard color.
- `↺` switches the layout by sending `Alt+Shift` and synchronizes the label
  layout with GNOME settings. No physical keyboard is needed to switch RU/EN.
- `😀` opens the built-in emoji palette and pastes the selected emoji.
- `📝` opens the first available editor from: GNOME Text Editor, Gedit, Xed,
  Mousepad, Kate, or KWrite.
- `📷` sends `Print Screen`, so the screenshot interface is provided by the
  current desktop environment.

## Saved settings

Settings are changed from the FlexBoard header, not by editing a file. Window
size, selected color and opacity are saved automatically in:

```text
~/.config/flexboard/settings.conf
```

## Uninstallation

```bash
./uninstall.sh
```

To remove saved settings too:

```bash
./uninstall.sh --purge
```

The system dependency packages and the optional udev/module configuration are
not removed automatically.

## License

MIT License. See [LICENSE](LICENSE).

---

## Кратко по-русски

FlexBoard — плавающая виртуальная клавиатура для Linux с русской и английской
раскладками и эмодзи. Цвет и прозрачность меняются прямо в шапке. Кнопка `↺` в
той же шапке переключает RU/EN без физической клавиатуры. В стандартной Ubuntu
Desktop обычно достаточно установить `python3-uinput`, выполнить `./install.sh`
и при необходимости разрешить доступ к `uinput` по инструкции выше.

### Элементы шапки

- `☰` показывает или скрывает расширенные элементы управления в шапке.
- `+` и `−` меняют прозрачность; число между ними показывает текущее значение.
- `Change Background` меняет цвет клавиатуры.
- `↺` переключает раскладку сочетанием `Alt+Shift` и синхронизирует отображаемую
  раскладку с настройками GNOME. Физическая клавиатура для переключения RU/EN
  не требуется.
- `😀` открывает встроенную панель эмодзи и вставляет выбранный эмодзи.
- `📝` открывает первый доступный текстовый редактор: GNOME Text Editor, Gedit,
  Xed, Mousepad, Kate или KWrite.
- `📷` отправляет нажатие `Print Screen`, поэтому интерфейс создания снимка
  экрана предоставляет текущее окружение рабочего стола.

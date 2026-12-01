# Activity Dashboard

Activity’s dashboard and process table with a configurable Sysmon-style readout for the Omarchy bar.

- Choose a stacked, one-line, or compact readout with CPU usage, RAM, GPU, disk usage, or CPU temperature. The gear controls network speeds and gives each selected metric its own warning threshold.
- Open the detailed view for per-thread CPU fill, RAM and swap, separate rows and graphs for detected GPUs, storage, and a sortable process table. **btop** sits immediately left of the process search.
- CPU, RAM, network, disk, and supported AMD GPU graphs keep their recent samples when the panel closes. Network shows downloads and uploads separately. NVIDIA is monitored while the detailed view is open, or while GPU is selected as a bar metric and the adapter is awake.
- One native sampler serves the bar widgets across displays. Process scanning runs while the panel is visible. Efficient sampling and optional process power estimates are configurable.

## Install

Activity Dashboard requires Omarchy Quattro on x86-64 Linux, a C++17 compiler such as GCC, and Make. Build the sampler from the checked-out source before enabling the widget.

~~~bash
omarchy plugin add https://github.com/ShahinMohamed/omarchy-activity-monitor.git
cd "${XDG_CONFIG_HOME:-$HOME/.config}/omarchy/plugins/io.github.shahinmohamed.activity-dashboard"
make
omarchy plugin enable io.github.shahinmohamed.activity-dashboard
~~~

The build reads `activity-sampler.cpp` and writes `build/activity-sampler`. The plugin runs that local executable. If the widget is already enabled and showing a build prompt, open the dashboard and press **R** after building. After updating the plugin, run `make -B` in the plugin directory and run `omarchy restart shell` to start using the rebuilt executable.

Process actions use Python 3. The **btop** shortcut needs `btop`, and the optional application launcher uses Hyprland, Quickshell, and `jq`.

## Use

- Click the readout to open Activity. Use the header actions to switch views, open settings, or detach the dashboard. Escape closes the dashboard, and the next open restores the last view.
- Hover over a graph to inspect its sample. Click Disk or Storage to switch devices or volumes.
- Use `/` to search processes, click a column heading to sort, and select a process to open the close confirmation.
- To enable **Activity Dashboard** in the app launcher, run these commands from the installed plugin directory:

  ~~~bash
  mkdir -p ~/.local/bin ~/.local/share/applications
  ln -sfn "$PWD/launcher/launch" ~/.local/bin/shahin-activity-dashboard
  install -m 644 launcher/io.github.shahinmohamed.activity-dashboard.desktop ~/.local/share/applications/
  ~~~

  Run `shahin-activity-dashboard --close-app` to open directly in app search.

Optional process power estimates show a share of measured CPU-package energy. If the kernel restricts RAPL access, the optional Arch helper can be installed explicitly with `makepkg --cleanbuild --install`. Its fixed sudoers rule permits the root-owned sampler to read RAPL in process-power-reader mode.

## Remove

~~~bash
omarchy plugin remove io.github.shahinmohamed.activity-dashboard
~~~

If you enabled the optional application launcher, remove
`~/.local/bin/shahin-activity-dashboard` and
`~/.local/share/applications/io.github.shahinmohamed.activity-dashboard.desktop`.
If you installed the power helper, uninstall `omarchy-activity-dashboard-power-helper`
with the system package manager.

## Verify

~~~bash
./test/all.sh
omarchy plugin validate .
~~~

MIT licensed. This variant builds on [Activity Monitor by Kristoffer Haugland](https://github.com/stappmus/omarchy-activity-monitor) and adapts the bar readout from [Omarchy Sysmon by navjottomer](https://github.com/navjottomer/omarchy-sysmon).

# Omarchy Activity Monitor

Activity’s dashboard and process table with a configurable Sysmon-style readout for the Omarchy bar.

- Choose a stacked, one-line, or compact readout with CPU usage, RAM, GPU, disk usage, or CPU temperature. The gear controls network speeds and gives each selected metric its own warning threshold.
- Open the detailed view for per-thread CPU fill, RAM and swap, separate rows and graphs for detected GPUs, storage, and a sortable process table. **btop** sits immediately left of the process search.
- CPU, RAM, network, disk, and supported AMD GPU graphs keep their recent samples when the panel closes. Network shows downloads and uploads separately. NVIDIA is monitored while the detailed view is open, or while GPU is selected as a bar metric and the adapter is awake.
- One native sampler serves the bar widgets across displays. Process scanning runs while the panel is visible. Efficient sampling and optional process power estimates are configurable.

## Install

~~~bash
omarchy plugin add git@github.com:ShahinMohamed/omarchy-activity-monitor.git --enable
~~~

Access to this repository is needed to clone it. The plugin uses the ID `stappmus.activity-monitor`. The bundled sampler targets x86-64. To rebuild it locally, run `make -B activity-sampler` in the plugin directory. The **btop** button uses the local `btop` installation.

## Use

- Click the readout to open Activity. Use the header actions to switch views, open settings, or detach the dashboard. Escape closes the dashboard, and the next open restores the last view.
- Hover over a graph to inspect its sample. Click Disk or Storage to switch devices or volumes.
- Use `/` to search processes, click a column heading to sort, and select a process to open the close confirmation.
- To enable **Activity Monitor** in the app launcher, run these commands from the installed plugin directory:

  ~~~bash
  mkdir -p ~/.local/bin ~/.local/share/applications
  ln -sfn "$PWD/launcher/launch" ~/.local/bin/stappmus-activity-monitor
  install -m 644 launcher/stappmus.activity-monitor.desktop ~/.local/share/applications/
  ~~~

  Run `stappmus-activity-monitor --close-app` to open directly in app search.

Optional process power estimates show a share of measured CPU-package energy. If the kernel restricts RAPL access, the optional Arch helper is available through `makepkg --cleanbuild --install`.

## Verify

~~~bash
make -B activity-sampler
./test/all.sh
omarchy plugin validate .
~~~

MIT licensed. This variant builds on [Activity Monitor by Kristoffer Haugland](https://github.com/stappmus/omarchy-activity-monitor) and adapts the bar readout from [Omarchy Sysmon by navjottomer](https://github.com/navjottomer/omarchy-sysmon).

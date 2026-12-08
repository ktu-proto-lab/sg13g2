#!/usr/bin/env python3
import sys
import os
import numpy as np
import matplotlib.pyplot as plt

if len(sys.argv) < 2:
    print("Usage: plot_ngspice.py <datafile.data>")
    sys.exit(1)

datafile = sys.argv[1]
metafile = os.path.splitext(datafile)[0] + '.meta'

title, xlabel, ylabel = 'Plot', 'time (s)', 'V'
labels = None
if os.path.exists(metafile):
    with open(metafile) as f:
        lines = [l.rstrip('\n') for l in f.readlines()]
        if len(lines) >= 1: title = lines[0]
        if len(lines) >= 2: xlabel = lines[1]
        if len(lines) >= 3: ylabel = lines[2]
        if len(lines) >= 4: labels = lines[3].split(',')

data = np.loadtxt(datafile)

if labels is None:
    n_signals = data.shape[1] // 2
    labels = [f'signal_{i}' for i in range(n_signals)]

fig, ax = plt.subplots(figsize=(9, 6))
for i, label in enumerate(labels):
    t = data[:, i*2]
    v = data[:, i*2 + 1]
    ax.plot(t, v, label=label, linewidth=1)

ax.set_xlabel(xlabel)
ax.set_ylabel(ylabel)
ax.set_title(title)
ax.grid(True)
ax.legend(loc='center left', bbox_to_anchor=(1.0, 0.5))
fig.subplots_adjust(left=0.08, right=0.82, top=0.92, bottom=0.1)

fig.canvas.draw()

toolbar = fig.canvas.toolbar
toolbar.update()
toolbar.push_current()

ax_main = ax

def on_scroll(event):
    ax = event.inaxes
    scale_factor = 1/1.1 if event.button == 'down' else 1.1

    if ax is not None:
        xlim = ax.get_xlim()
        ylim = ax.get_ylim()
        xdata = event.xdata
        ydata = event.ydata

        new_width = (xlim[1] - xlim[0]) * scale_factor
        new_height = (ylim[1] - ylim[0]) * scale_factor

        relx = (xlim[1] - xdata) / (xlim[1] - xlim[0])
        rely = (ylim[1] - ydata) / (ylim[1] - ylim[0])

        ax.set_xlim([xdata - new_width * (1 - relx), xdata + new_width * relx])
        ax.set_ylim([ydata - new_height * (1 - rely), ydata + new_height * rely])
    else:
        bbox = ax_main.get_position()
        fig_width, fig_height = fig.get_size_inches() * fig.dpi
        mouse_x, mouse_y = event.x, event.y

        if mouse_y < bbox.y0 * fig_height:
            xlim = ax_main.get_xlim()
            xcenter = (xlim[0] + xlim[1]) / 2
            new_width = (xlim[1] - xlim[0]) * scale_factor
            ax_main.set_xlim([xcenter - new_width/2, xcenter + new_width/2])
        elif mouse_x < bbox.x0 * fig_width:
            ylim = ax_main.get_ylim()
            ycenter = (ylim[0] + ylim[1]) / 2
            new_height = (ylim[1] - ylim[0]) * scale_factor
            ax_main.set_ylim([ycenter - new_height/2, ycenter + new_height/2])

    fig.canvas.draw_idle()
    toolbar.push_current()

fig.canvas.mpl_connect('scroll_event', on_scroll)

# ---------------------------------------------------------------------------
# A/B cursor-distance markers
# ---------------------------------------------------------------------------
# X-axis (vertical lines):   press 'a' / 'b'            (lowercase)
# Y-axis (horizontal lines): press 'A' / 'B'  -> Shift+a/Shift+b, or with
#                             Caps Lock on, plain 'a'/'b'
# Pressing the same one again removes it (toggle). Once both A and B exist
# on an axis, the distance between them (and 1/distance) is shown in a box.
# Ctrl+K clears all four markers (X and Y, A and B) at once.
# Click directly on an existing marker's label to edit it right there on the
# chart: type the new value, then Enter, click away, or move focus off the
# window to save it. Escape is the only way to cancel and keep the old value.
# A value outside the currently visible axis range is silently ignored -
# the marker just keeps its previous value.

markers_x = {'A': None, 'B': None}   # key -> x value
markers_y = {'A': None, 'B': None}   # key -> y value
artists_x = {'A': None, 'B': None}   # key -> (vline, text)
artists_y = {'A': None, 'B': None}   # key -> (hline, text)
diff_artist_x = None
diff_artist_y = None

MARKER_COLOR = {'A': 'red', 'B': 'blue'}

def _remove_marker_x(key):
    if artists_x[key] is not None:
        vline, text = artists_x[key]
        vline.remove()
        text.remove()
        artists_x[key] = None
    markers_x[key] = None

def _add_marker_x(key, x):
    color = MARKER_COLOR[key]
    vline = ax.axvline(x, color=color, linestyle='--', linewidth=1)
    # y in axes-fraction so the label stays pinned to the top as you zoom/pan
    text = ax.text(
        x, 0.98, f'{key}\nx={x:.6g}',
        transform=ax.get_xaxis_transform(),
        ha='center', va='top', color=color, fontsize=9,
        bbox=dict(boxstyle='round,pad=0.2', fc='white', ec=color, alpha=0.85),
        picker=5,
    )
    artists_x[key] = (vline, text)
    markers_x[key] = x

def _remove_marker_y(key):
    if artists_y[key] is not None:
        hline, text = artists_y[key]
        hline.remove()
        text.remove()
        artists_y[key] = None
    markers_y[key] = None

def _add_marker_y(key, y):
    color = MARKER_COLOR[key]
    hline = ax.axhline(y, color=color, linestyle=':', linewidth=1)
    # x in axes-fraction so the label stays pinned to the left as you zoom/pan
    text = ax.text(
        0.02, y, f'{key}  y={y:.6g}',
        transform=ax.get_yaxis_transform(),
        ha='left', va='center', color=color, fontsize=9,
        bbox=dict(boxstyle='round,pad=0.2', fc='white', ec=color, alpha=0.85),
        picker=5,
    )
    artists_y[key] = (hline, text)
    markers_y[key] = y

def _update_diff_x():
    global diff_artist_x
    if diff_artist_x is not None:
        diff_artist_x.remove()
        diff_artist_x = None

    if markers_x['A'] is not None and markers_x['B'] is not None:
        dx = markers_x['B'] - markers_x['A']
        label = f'\u0394x = {dx:.6g}'
        if dx != 0:
            label += f'\n1/\u0394x = {1.0/abs(dx):.6g}'
        diff_artist_x = ax.text(
            0.02, 0.98, label,
            transform=ax.transAxes,
            ha='left', va='top', fontsize=10, color='black',
            bbox=dict(boxstyle='round,pad=0.3', fc='yellow', ec='black', alpha=0.85),
        )

def _update_diff_y():
    global diff_artist_y
    if diff_artist_y is not None:
        diff_artist_y.remove()
        diff_artist_y = None

    if markers_y['A'] is not None and markers_y['B'] is not None:
        dy = markers_y['B'] - markers_y['A']
        label = f'\u0394y = {dy:.6g}'
        if dy != 0:
            label += f'\n1/\u0394y = {1.0/abs(dy):.6g}'
        diff_artist_y = ax.text(
            0.98, 0.98, label,
            transform=ax.transAxes,
            ha='right', va='top', fontsize=10, color='black',
            bbox=dict(boxstyle='round,pad=0.3', fc='lightgreen', ec='black', alpha=0.85),
        )

def on_key(event):
    if editing['axis'] is not None:
        k = event.key
        if k in ('enter', 'return'):
            _finish_editing(commit=True)
        elif k == 'escape':
            _finish_editing(commit=False)
        elif k == 'backspace':
            buf, pos = editing['buffer'], editing['pos']
            if pos > 0:
                editing['buffer'] = buf[:pos-1] + buf[pos:]
                editing['pos'] = pos - 1
            cursor_state['visible'] = True
            _refresh_editing_label()
        elif k == 'delete':
            buf, pos = editing['buffer'], editing['pos']
            if pos < len(buf):
                editing['buffer'] = buf[:pos] + buf[pos+1:]
            cursor_state['visible'] = True
            _refresh_editing_label()
        elif k == 'left':
            editing['pos'] = max(0, editing['pos'] - 1)
            cursor_state['visible'] = True
            _refresh_editing_label()
        elif k == 'right':
            editing['pos'] = min(len(editing['buffer']), editing['pos'] + 1)
            cursor_state['visible'] = True
            _refresh_editing_label()
        elif k == 'home':
            editing['pos'] = 0
            cursor_state['visible'] = True
            _refresh_editing_label()
        elif k == 'end':
            editing['pos'] = len(editing['buffer'])
            cursor_state['visible'] = True
            _refresh_editing_label()
        elif k is not None and len(k) == 1 and k in '0123456789.-+eE':
            buf, pos = editing['buffer'], editing['pos']
            editing['buffer'] = buf[:pos] + k + buf[pos:]
            editing['pos'] = pos + 1
            cursor_state['visible'] = True
            _refresh_editing_label()
        return  # swallow all keys while editing; don't fall through

    if event.key == 'ctrl+k':
        for key in ('A', 'B'):
            _remove_marker_x(key)
            _remove_marker_y(key)
        _update_diff_x()
        _update_diff_y()
        fig.canvas.draw_idle()
        return

    if event.key not in ('a', 'b', 'A', 'B'):
        return
    if event.inaxes is not ax:
        return  # need a valid cursor position on the main axes

    if event.key in ('a', 'b'):
        key = event.key.upper()
        if markers_x[key] is not None:
            _remove_marker_x(key)
        else:
            _add_marker_x(key, event.xdata)
        _update_diff_x()
    else:
        key = event.key  # already 'A' or 'B'
        if markers_y[key] is not None:
            _remove_marker_y(key)
        else:
            _add_marker_y(key, event.ydata)
        _update_diff_y()

    fig.canvas.draw_idle()

fig.canvas.mpl_connect('key_press_event', on_key)

# ---------------------------------------------------------------------------
# Inline editing directly on the chart
# ---------------------------------------------------------------------------
# Click a marker's label -> it turns into a live edit field right there on
# the chart. Type digits/./-/e to change the value, Backspace to correct,
# Enter to commit, Escape to cancel. Clicking elsewhere while editing also
# cancels.

editing = {'axis': None, 'key': None, 'buffer': '', 'pos': 0}
cursor_state = {'visible': True}

EDIT_BBOX_COLOR = 'lightyellow'
CURSOR_CHAR = '|'


def _cursor_char():
    return CURSOR_CHAR if cursor_state['visible'] else ' '


def _rendered_buffer():
    buf, pos = editing['buffer'], editing['pos']
    return f'{buf[:pos]}{_cursor_char()}{buf[pos:]}'


def _start_editing(axis, key):
    _suspend_nav_keymaps()
    editing['axis'] = axis
    editing['key'] = key
    cursor_state['visible'] = True
    if axis == 'x':
        editing['buffer'] = f'{markers_x[key]:.10g}'
        editing['pos'] = len(editing['buffer'])
        _, text = artists_x[key]
        text.set_text(f'{key}\nx={_rendered_buffer()}')
    else:
        editing['buffer'] = f'{markers_y[key]:.10g}'
        editing['pos'] = len(editing['buffer'])
        _, text = artists_y[key]
        text.set_text(f'{key}  y={_rendered_buffer()}')
    text.set_bbox(dict(boxstyle='round,pad=0.2', fc=EDIT_BBOX_COLOR,
                        ec=MARKER_COLOR[key], alpha=0.95))
    fig.canvas.draw_idle()


def _refresh_editing_label():
    axis, key = editing['axis'], editing['key']
    if axis == 'x' and artists_x[key] is not None:
        _, text = artists_x[key]
        text.set_text(f'{key}\nx={_rendered_buffer()}')
    elif axis == 'y' and artists_y[key] is not None:
        _, text = artists_y[key]
        text.set_text(f'{key}  y={_rendered_buffer()}')
    fig.canvas.draw_idle()


def _on_cursor_blink():
    if editing['axis'] is not None:
        cursor_state['visible'] = not cursor_state['visible']
        _refresh_editing_label()

blink_timer = fig.canvas.new_timer(interval=500)
blink_timer.add_callback(_on_cursor_blink)
blink_timer.start()


def _finish_editing(commit):
    axis, key, buffer = editing['axis'], editing['key'], editing['buffer']
    if axis is None:
        return

    value = None
    if commit:
        try:
            value = float(buffer)
        except ValueError:
            value = None

        if value is not None:
            lo, hi = (ax.get_xlim() if axis == 'x' else ax.get_ylim())
            if not (lo <= value <= hi):
                value = None

    if value is not None:
        if axis == 'x':
            _remove_marker_x(key)
            _add_marker_x(key, value)
            _update_diff_x()
        else:
            _remove_marker_y(key)
            _add_marker_y(key, value)
            _update_diff_y()
    else:
        if axis == 'x' and artists_x[key] is not None:
            _, text = artists_x[key]
            text.set_text(f'{key}\nx={markers_x[key]:.6g}')
            text.set_bbox(dict(boxstyle='round,pad=0.2', fc='white',
                                ec=MARKER_COLOR[key], alpha=0.85))
        elif axis == 'y' and artists_y[key] is not None:
            _, text = artists_y[key]
            text.set_text(f'{key}  y={markers_y[key]:.6g}')
            text.set_bbox(dict(boxstyle='round,pad=0.2', fc='white',
                                ec=MARKER_COLOR[key], alpha=0.85))

    editing['axis'] = None
    editing['key'] = None
    editing['buffer'] = ''
    editing['pos'] = 0
    _restore_nav_keymaps()
    fig.canvas.draw_idle()

def on_click_for_edit(event):
    hit_any = False
    for key in ('A', 'B'):
        if artists_x[key] is not None:
            _, text = artists_x[key]
            if text.contains(event)[0]:
                hit_any = True
                _start_editing('x', key)
        if artists_y[key] is not None:
            _, text = artists_y[key]
            if text.contains(event)[0]:
                hit_any = True
                _start_editing('y', key)

    if not hit_any and editing['axis'] is not None:
        # clicked away from the label while editing -> save, like losing focus
        _finish_editing(commit=True)


fig.canvas.mpl_connect('button_press_event', on_click_for_edit)


def on_figure_leave(event):
    # mouse left the whole figure (e.g. switched to another window) while
    # editing -> treat like a focus loss and save
    if editing['axis'] is not None:
        _finish_editing(commit=True)


fig.canvas.mpl_connect('figure_leave_event', on_figure_leave)

# ---------------------------------------------------------------------------
# Try to grab window focus on startup (helps when launched backgrounded,
# e.g. `shell python3 ... &` from ngspice, where the window may open
# without keyboard focus). Whether this actually works depends on your
# window manager - some (especially on Wayland) deliberately block
# programmatic focus-stealing, in which case a single click into the
# window is still needed the first time.
# ---------------------------------------------------------------------------

def _try_focus_window():
    try:
        win = fig.canvas.manager.window
    except Exception:
        return
    for method_name in ('present', 'activateWindow', 'raise_', 'focus_force', 'lift'):
        method = getattr(win, method_name, None)
        if callable(method):
            try:
                method()
            except Exception:
                pass

def _focus_once():
    _try_focus_window()
    focus_timer.stop()

focus_timer = fig.canvas.new_timer(interval=200)
focus_timer.add_callback(_focus_once)
focus_timer.start()



_SAVED_KEYMAPS = {}
_KEYMAP_NAMES = ['keymap.back', 'keymap.forward', 'keymap.home']

def _suspend_nav_keymaps():
    for name in _KEYMAP_NAMES:
        _SAVED_KEYMAPS[name] = plt.rcParams[name]
        plt.rcParams[name] = []

def _restore_nav_keymaps():
    for name in _KEYMAP_NAMES:
        if name in _SAVED_KEYMAPS:
            plt.rcParams[name] = _SAVED_KEYMAPS[name]
    _SAVED_KEYMAPS.clear()
    
    

plt.show()

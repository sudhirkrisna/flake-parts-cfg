import Cairo from 'cairo';
import Clutter from 'gi://Clutter';
import St from 'gi://St';
import * as Main from 'resource:///org/gnome/shell/ui/main.js';
import { Extension } from 'resource:///org/gnome/shell/extensions/extension.js';

// wallpaper size and the ripple's position and timing
const WALL_W = 3000, WALL_H = 1722;
const CENTRE_X = 0.479, CENTRE_Y = 0.522;
const DURATION = 2400;   // ms, per ripple
const RIPPLES = 3;
const GAP = 500;         // ms between ripples
const TOTAL = DURATION + (RIPPLES - 1) * GAP;
const STRENGTH = 0.5;    // 0 to 1

function findBackgrounds(actor, found = []) {
    if (actor.constructor.name === 'WorkspaceBackground')
        found.push(actor);
    else
        actor.get_children().forEach(child => findBackgrounds(child, found));
    return found;
}

function drawRipple(area, t) {
    const cr = area.get_context();
    const [w, h] = area.get_surface_size();
    // same "zoom" scaling GNOME uses for the wallpaper
    const k = Math.max(w / WALL_W, h / WALL_H);
    const x = (w - WALL_W * k) / 2 + CENTRE_X * WALL_W * k;
    const y = (h - WALL_H * k) / 2 + CENTRE_Y * WALL_H * k;
    const spread = 1 - (1 - t) ** 2;
    const rx = WALL_W * k * (0.07 + 0.12 * spread);
    const alpha = STRENGTH * Math.min(1, t * 6) * (1 - t);

    cr.save();
    cr.translate(x, y);
    cr.scale(rx, rx / 5);
    cr.arc(0, 0, 1, 0, Math.PI);   // front half only, so it stays off the swan
    cr.restore();

    const fade = new Cairo.LinearGradient(x - rx, 0, x + rx, 0);
    fade.addColorStopRGBA(0, 1, 1, 1, 0);
    fade.addColorStopRGBA(0.3, 1, 1, 1, alpha);
    fade.addColorStopRGBA(0.7, 1, 1, 1, alpha);
    fade.addColorStopRGBA(1, 1, 1, 1, 0);
    cr.setSource(fade);
    cr.setLineWidth(Math.max(1, 3 * k));
    cr.stroke();
    cr.$dispose();
}

function draw(area, elapsed) {
    for (let i = 0; i < RIPPLES; i++) {
        const t = (elapsed - i * GAP) / DURATION;
        if (t > 0 && t < 1)
            drawRipple(area, t);
    }
}

export default class SwanRipple extends Extension {
    enable() {
        this._areas = new Set();
        this._shownId = Main.overview.connect('shown', () => this._ripple());
        this._hiddenId = Main.overview.connect('hidden', () => this._clear());
    }

    _ripple() {
        this._clear();
        for (const background of findBackgrounds(Main.layoutManager.overviewGroup)) {
            const area = new St.DrawingArea({
                x_expand: true,
                y_expand: true,
                x_align: Clutter.ActorAlign.FILL,
                y_align: Clutter.ActorAlign.FILL,
            });
            const timeline = new Clutter.Timeline({ actor: area, duration: TOTAL });
            area.connect('repaint', () => draw(area, timeline.get_progress() * TOTAL));
            timeline.connect('new-frame', () => area.queue_repaint());
            timeline.connect('completed', () => area.destroy());
            area.connect('destroy', () => {
                timeline.stop();
                this._areas.delete(area);
            });
            background._backgroundGroup.add_child(area);
            this._areas.add(area);
            timeline.start();
        }
    }

    _clear() {
        [...this._areas].forEach(area => area.destroy());
    }

    disable() {
        Main.overview.disconnect(this._shownId);
        Main.overview.disconnect(this._hiddenId);
        this._clear();
        this._areas = null;
    }
}
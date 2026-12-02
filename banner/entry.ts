// Entry for the banner's skyline. `bfl-scene` is aliased by render.sh to the
// bfl-design repo's src/lib/pixelScene, so the scene code stays private.
import { DALLAS_W, DALLAS_H, renderDallasSky, renderDallasCity, drawDallasStars, drawDallasLights, drawDallasFoliage } from 'bfl-scene/dallas';
(window as any).paintDallas = (canvas: HTMLCanvasElement, state: any, t = 4.2) => {
  canvas.width = DALLAS_W; canvas.height = DALLAS_H;
  const ctx = canvas.getContext('2d')!; ctx.imageSmoothingEnabled = false;
  const layer = (paint: (c: CanvasRenderingContext2D) => void) => { const c = document.createElement('canvas'); c.width = DALLAS_W; c.height = DALLAS_H; const x = c.getContext('2d')!; paint(x); return c; };
  ctx.drawImage(layer(c => renderDallasSky(c, state)), 0, 0);
  drawDallasStars(ctx, state, t);
  ctx.drawImage(layer(c => renderDallasCity(c, state, { foliage: false })), 0, 0);
  drawDallasLights(ctx, state, t);
  drawDallasFoliage(ctx, state, t);
};

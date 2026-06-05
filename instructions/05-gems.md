# 05–08 — Драгоценные камни

Процедурные (чистый Three.js, без загрузки файлов).

## Общая функция текстуры

```js
function createGemTexture(baseColor) {
  const c = document.createElement('canvas');
  c.width = 512; c.height = 512;
  const ctx = c.getContext('2d');
  ctx.fillStyle = baseColor;
  ctx.fillRect(0, 0, 512, 512);
  for (let i = 0; i < 60; i++) {
    const x = Math.random() * 512, y = Math.random() * 512;
    const r = 20 + Math.random() * 50;
    ctx.beginPath();
    for (let j = 0; j <= 6; j++) {
      const a = j * Math.PI / 3;
      j === 0 ? ctx.moveTo(x + r * Math.cos(a), y + r * Math.sin(a)) : ctx.lineTo(x + r * Math.cos(a), y + r * Math.sin(a));
    }
    ctx.closePath();
    ctx.fillStyle = Math.random() > 0.5 ? `rgba(255,255,255,${0.05 + Math.random() * 0.2})` : `rgba(0,0,0,${0.03 + Math.random() * 0.15})`;
    ctx.fill();
  }
  const tex = new THREE.CanvasTexture(c);
  tex.wrapS = tex.wrapT = THREE.RepeatWrapping;
  tex.repeat.set(1, 1);
  return tex;
}
```

## 05 — Рубин

```js
// для драгоценного камня (рубин)
const geo = new THREE.OctahedronGeometry(0.8, 0);
const tex = createGemTexture('#cc2244');
const mat = new THREE.MeshPhysicalMaterial({
  map: tex,
  color: new THREE.Color('#cc2244'),
  emissive: new THREE.Color('#cc2244'),
  emissiveIntensity: 0.15,
  roughness: 0.2,
  metalness: 0.3,
  clearcoat: 0.4,
  clearcoatRoughness: 0.2,
  flatShading: true,
});
const mesh = new THREE.Mesh(geo, mat);
mesh.position.y = 0.2;
scene.add(mesh);
```

## 06 — Сапфир

```js
// для драгоценного камня (сапфир)
const geo = new THREE.DodecahedronGeometry(0.8);
const tex = createGemTexture('#2244cc');
const mat = new THREE.MeshPhysicalMaterial({
  map: tex,
  color: new THREE.Color('#2244cc'),
  emissive: new THREE.Color('#2244cc'),
  emissiveIntensity: 0.15,
  roughness: 0.2,
  metalness: 0.3,
  clearcoat: 0.4,
  clearcoatRoughness: 0.2,
  flatShading: true,
});
const mesh = new THREE.Mesh(geo, mat);
mesh.position.y = 0.2;
scene.add(mesh);
```

## 07 — Изумруд

```js
// для драгоценного камня (изумруд)
const geo = new THREE.IcosahedronGeometry(0.8, 0);
const tex = createGemTexture('#22aa66');
const mat = new THREE.MeshPhysicalMaterial({
  map: tex,
  color: new THREE.Color('#22aa66'),
  emissive: new THREE.Color('#22aa66'),
  emissiveIntensity: 0.15,
  roughness: 0.2,
  metalness: 0.3,
  clearcoat: 0.4,
  clearcoatRoughness: 0.2,
  flatShading: true,
});
const mesh = new THREE.Mesh(geo, mat);
mesh.position.y = 0.2;
scene.add(mesh);
```

## 08 — Аметист

```js
// для драгоценного камня (аметист)
const geo = new THREE.TetrahedronGeometry(0.9);
const tex = createGemTexture('#9944bb');
const mat = new THREE.MeshPhysicalMaterial({
  map: tex,
  color: new THREE.Color('#9944bb'),
  emissive: new THREE.Color('#9944bb'),
  emissiveIntensity: 0.15,
  roughness: 0.2,
  metalness: 0.3,
  clearcoat: 0.4,
  clearcoatRoughness: 0.2,
  flatShading: true,
});
const mesh = new THREE.Mesh(geo, mat);
mesh.position.y = 0.2;
scene.add(mesh);
```

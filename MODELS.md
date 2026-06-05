# Инструкции по использованию 3D моделей

## Формат запроса
`пак 1, модель 01` → инструкция по загрузке змеи с текстурами

---

## Пак 1 — Игровые ассеты (01–04)

### 01 — Змея (Snake)

**Файл модели:** `ассеты/змея/source/Snake-compressed-compressed.glb`
**Текстуры (вариант a1):** `ассеты/змея/textures/mn_sdsn_00_a1_{d,n,orm,e}.jpg`

```js
import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js';

function enc(path) {
  return path.split('/').map(s => encodeURIComponent(s)).join('/');
}

const loader = new GLTFLoader();
const gltf = await loader.loadAsync(enc('ассеты/змея/source/Snake-compressed-compressed.glb'));
const model = gltf.scene;

const tl = new THREE.TextureLoader();
const base = enc('ассеты/змея/textures/mn_sdsn_00_');

const loadTex = async (path, cs) => {
  const t = await tl.loadAsync(path);
  if (cs) t.colorSpace = cs;
  return t;
};

const diffuse = await loadTex(base + 'a1_d.jpg', THREE.SRGBColorSpace);
const normal  = await loadTex(base + 'a1_n.jpg', THREE.LinearSRGBColorSpace);
const orm     = await loadTex(base + 'a1_orm.jpg', THREE.LinearSRGBColorSpace);

model.traverse(child => {
  if (child.isMesh) {
    child.material = new THREE.MeshStandardMaterial({
      map: diffuse,
      normalMap: normal,
      roughnessMap: orm,
      metalnessMap: orm,
      roughness: 0.6,
      metalness: 0.3,
    });
  }
});
```

**Варианты скинов:** a1–a8. Заменить `a1` на `a2`–`a8` в именах файлов.
Некоторые скины (a2, a8) имеют emissive карту (`*_e.jpg`):
```js
const emissive = await loadTex(base + 'a2_e.jpg', THREE.SRGBColorSpace);
// добавить в материал: emissiveMap, emissive: 0xffffff, emissiveIntensity: 0.4
```

---

### 02 — Кот (Cat)

**Файл модели:** `ассеты/котик/source/cat7.fbx`
**Текстуры:** `ассеты/котик/textures/`

```js
import { FBXLoader } from 'three/addons/loaders/FBXLoader.js';

function enc(path) {
  return path.split('/').map(s => encodeURIComponent(s)).join('/');
}

const fbxLoader = new FBXLoader();
const model = await fbxLoader.loadAsync(enc('ассеты/котик/source/cat7.fbx'));

const TEX_BASE = enc('ассеты/котик/textures/');
const tl = new THREE.TextureLoader();

const TEXTURE_RULES = [
  { keyword: 'Body',     color: 'Body.png',          normal: null },
  { keyword: 'Head',     color: 'Head.png',          normal: 'Head_normal_2K.png' },
  { keyword: 'LeftArm',  color: 'LeftArm_Color.png', normal: 'LeftArm_Normal.png' },
  { keyword: 'RightArm', color: 'RightArm_Color.png', normal: 'RightArm_Normal.png' },
  { keyword: 'Coin',     color: 'Coin_Color.png',    normal: 'Coin_Normal_2k.png' },
];

async function loadTex(path, cs) {
  const t = await tl.loadAsync(TEX_BASE + path);
  if (cs) t.colorSpace = cs;
  return t;
}

async function applyTextures(model) {
  for (const rule of TEXTURE_RULES) {
    const texColor = await loadTex(rule.color, THREE.SRGBColorSpace);
    const texNormal = rule.normal ? await loadTex(rule.normal, THREE.LinearSRGBColorSpace) : null;
    model.traverse(child => {
      if (child.isMesh && child.name.toLowerCase().includes(rule.keyword.toLowerCase())) {
        child.material = new THREE.MeshStandardMaterial({
          map: texColor,
          normalMap: texNormal,
          roughness: 0.6,
          metalness: 0.1,
        });
      }
    });
  }
}

await applyTextures(model);
```

---

### 03 — Монета (Coin)

**Файл модели:** `ассеты/монета/source/coin.fbx`
**Текстуры (PBR):** `ассеты/монета/textures/`

```js
import { FBXLoader } from 'three/addons/loaders/FBXLoader.js';

function enc(path) {
  return path.split('/').map(s => encodeURIComponent(s)).join('/');
}

const fbxLoader = new FBXLoader();
const model = await fbxLoader.loadAsync(enc('ассеты/монета/source/coin.fbx'));

const TEX_BASE = enc('ассеты/монета/textures/');
const tl = new THREE.TextureLoader();

const loadTex = async (path, cs) => {
  const t = await tl.loadAsync(TEX_BASE + path);
  if (cs) t.colorSpace = cs;
  return t;
};

const albedo      = await loadTex('albedo.png', THREE.SRGBColorSpace);
const roughness   = await loadTex('roughness.png', THREE.LinearSRGBColorSpace);
const metallic    = await loadTex('metalloic.png', THREE.LinearSRGBColorSpace);
const heightSpec  = await loadTex('coinheight_specular(3).png', THREE.LinearSRGBColorSpace);

model.traverse(child => {
  if (child.isMesh) {
    child.material = new THREE.MeshStandardMaterial({
      map: albedo,
      roughnessMap: roughness,
      metalnessMap: metallic,
      bumpMap: heightSpec,
      bumpScale: 0.02,
      roughness: 0.3,
      metalness: 0.8,
    });
  }
});
```

---

### 04 — Камень (Stone)

**Файл модели:** `ассеты/препятствие каамень/stone.fbx`
**Текстуры (PBR + LowPoly):** `ассеты/препятствие каамень/`

```js
import { FBXLoader } from 'three/addons/loaders/FBXLoader.js';

function enc(path) {
  return path.split('/').map(s => encodeURIComponent(s)).join('/');
}

const fbxLoader = new FBXLoader();
const model = await fbxLoader.loadAsync(enc('ассеты/препятствие каамень/stone.fbx'));

const TEX_BASE = enc('ассеты/препятствие каамень/');
const tl = new THREE.TextureLoader();

const loadTex = async (path, cs) => {
  const t = await tl.loadAsync(TEX_BASE + path);
  if (cs) t.colorSpace = cs;
  return t;
};

// Вариант PBR/High
const colorTex   = await loadTex('Material_Base_Color.png', THREE.SRGBColorSpace);
const normalTex  = await loadTex('Material_Normal_OpenGL.png', THREE.LinearSRGBColorSpace);
const roughTex   = await loadTex('Material_Roughness.png', THREE.LinearSRGBColorSpace);
const metalTex   = await loadTex('Material_Metallic.png', THREE.LinearSRGBColorSpace);
const aoTex      = await loadTex('Material_Mixed_AO.png', THREE.LinearSRGBColorSpace);

model.traverse(child => {
  if (child.isMesh) {
    child.material = new THREE.MeshStandardMaterial({
      map: colorTex,
      normalMap: normalTex,
      roughnessMap: roughTex,
      metalnessMap: metalTex,
      aoMap: aoTex,
      roughness: 1,
      metalness: 1,
    });
  }
});

// Вариант LowPoly (альтернативные текстуры):
// - stone_low_Material_Diffuse.png
// - stone_low_Material_Normal.png
// (без roughness/metallic/ao)
```

---

## Пак 2 — Драгоценные камни (05–08)

Все 4 камня процедурные — не требуют загрузки файлов моделей или текстур.
Генерируются через Three.js + Canvas.

### 05 — Рубин (Ruby)

```js
const geo = new THREE.OctahedronGeometry(0.8, 0);
const mat = new THREE.MeshPhysicalMaterial({
  color: new THREE.Color('#cc2244'),
  emissive: new THREE.Color('#cc2244'),
  emissiveIntensity: 0.15,
  roughness: 0.2,
  metalness: 0.3,
  clearcoat: 0.4,
  clearcoatRoughness: 0.2,
  flatShading: true,
  map: createGemTexture('#cc2244'), // см. функцию createGemTexture ниже
});
const mesh = new THREE.Mesh(geo, mat);
scene.add(mesh);
```

### 06 — Сапфир (Sapphire)

```js
const geo = new THREE.DodecahedronGeometry(0.8);
// цвет: '#2244cc'
// всё остальное как у рубина
```

### 07 — Изумруд (Emerald)

```js
const geo = new THREE.IcosahedronGeometry(0.8, 0);
// цвет: '#22aa66'
```

### 08 — Аметист (Amethyst)

```js
const geo = new THREE.TetrahedronGeometry(0.9);
// цвет: '#9944bb'
```

### Общая функция createGemTexture

```js
function createGemTexture(baseColor) {
  const c = document.createElement('canvas');
  c.width = 512; c.height = 512;
  const ctx = c.getContext('2d');
  const r1 = 20 + Math.random() * 30;
  const r2 = 10 + Math.random() * 20;

  ctx.fillStyle = baseColor;
  ctx.fillRect(0, 0, 512, 512);

  for (let i = 0; i < 60; i++) {
    const x = Math.random() * 512;
    const y = Math.random() * 512;
    const r = r1 + Math.random() * r2;
    const alpha = 0.1 + Math.random() * 0.3;
    const bright = Math.random() > 0.5;
    ctx.beginPath();
    ctx.moveTo(x + r * Math.cos(0), y + r * Math.sin(0));
    for (let j = 1; j <= 6; j++) {
      const a = j * Math.PI / 3;
      ctx.lineTo(x + r * Math.cos(a), y + r * Math.sin(a));
    }
    ctx.closePath();
    if (bright) {
      ctx.fillStyle = `rgba(255,255,255,${alpha * 0.5})`;
    } else {
      ctx.fillStyle = `rgba(0,0,0,${alpha * 0.3})`;
    }
    ctx.fill();
  }

  for (let i = 0; i < 30; i++) {
    const x = Math.random() * 512;
    const y = Math.random() * 512;
    ctx.beginPath();
    ctx.moveTo(x, y - 20);
    ctx.lineTo(x + 15, y + 10);
    ctx.lineTo(x - 15, y + 10);
    ctx.closePath();
    ctx.fillStyle = `rgba(255,255,255,${0.05 + Math.random() * 0.15})`;
    ctx.fill();
  }

  const tex = new THREE.CanvasTexture(c);
  tex.wrapS = tex.wrapT = THREE.RepeatWrapping;
  tex.repeat.set(1, 1);
  return tex;
}
```

---

## Общие правила

1. **Кодировка путей:** все пути с кириллицей оборачивать через `enc()`:
   ```js
   function enc(path) {
     return path.split('/').map(s => encodeURIComponent(s)).join('/');
   }
   ```

2. **HTTP-сервер:** модели и текстуры грузятся только через HTTP-сервер (`file://` блокируется CORS).

3. **Three.js версия:** `three@0.170.0` с CDN:
   ```html
   <script type="importmap">
     {
       "imports": {
         "three": "https://cdn.jsdelivr.net/npm/three@0.170.0/build/three.module.js",
         "three/addons/": "https://cdn.jsdelivr.net/npm/three@0.170.0/examples/jsm/"
       }
     }
   </script>
   ```

4. **Загрузчики:**
   - GLB → `GLTFLoader` (import from `three/addons/loaders/GLTFLoader.js`)
   - FBX → `FBXLoader` (import from `three/addons/loaders/FBXLoader.js`)
   - Процедурные → без загрузчика, чистый Three.js

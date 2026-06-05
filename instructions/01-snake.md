# 01 — Змея

```js
// для змеи
function enc(path) {
  return path.split('/').map(s => encodeURIComponent(s)).join('/');
}

import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js';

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

scene.add(model);
```

**Варианты скинов:** a1–a8. Заменить `a1` на `a2`–`a8` в именах файлов.

С emissive картой (`*_e.jpg`):
```js
const emissive = await loadTex(base + 'a2_e.jpg', THREE.SRGBColorSpace);
// добавить в материал: emissiveMap, emissive, emissiveIntensity
```

# 04 — Камень

```js
// для препятствия
function enc(path) {
  return path.split('/').map(s => encodeURIComponent(s)).join('/');
}

import { FBXLoader } from 'three/addons/loaders/FBXLoader.js';

const fbxLoader = new FBXLoader();
const model = await fbxLoader.loadAsync(enc('ассеты/препятствие каамень/stone.fbx'));

const TEX_BASE = enc('ассеты/препятствие каамень/');
const tl = new THREE.TextureLoader();

const loadTex = async (path, cs) => {
  const t = await tl.loadAsync(TEX_BASE + path);
  if (cs) t.colorSpace = cs;
  return t;
};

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

scene.add(model);
```

**LowPoly вариант:** `stone_low_Material_Diffuse.png` + `stone_low_Material_Normal.png` (без roughness/metallic/ao).

# 03 — Монета

```js
// для монеты
function enc(path) {
  return path.split('/').map(s => encodeURIComponent(s)).join('/');
}

import { FBXLoader } from 'three/addons/loaders/FBXLoader.js';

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

scene.add(model);
```

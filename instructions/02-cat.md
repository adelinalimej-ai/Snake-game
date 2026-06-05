# 02 — Кот

```js
// для кота
function enc(path) {
  return path.split('/').map(s => encodeURIComponent(s)).join('/');
}

import { FBXLoader } from 'three/addons/loaders/FBXLoader.js';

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
scene.add(model);
```

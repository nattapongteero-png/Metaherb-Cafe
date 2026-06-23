'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"flutter_bootstrap.js": "2bd8138ca86cf350a1622d183bc22e8b",
"version.json": "ae64911214985b31f024a004173f0a6c",
"index.html": "a8e58c5482df92a60cd984b829363e3e",
"/": "a8e58c5482df92a60cd984b829363e3e",
"main.dart.js": "5138440740967a912732e719ae1e0bcf",
"flutter.js": "888483df48293866f9f41d3d9274a779",
"favicon.png": "2704101cb06ce66e2000356a312be25c",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/app_launcher_icon.png": "8fc782d87509e97649c824c4922e226e",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/error_image.png": "3966de194d2480a8fbf2e70b8528e2d5",
"assets/AssetManifest.json": "aaa2a29ffd6439202d87af49690e9425",
"assets/NOTICES": "c71d6fbfed385cc0cfba167af63e5978",
"assets/FontManifest.json": "12705620c80918ccc2f7ed728e694c91",
"assets/AssetManifest.bin.json": "91055d31868f36a54f863adceb932a0b",
"assets/packages/cupertino_icons/assets/CupertinoIcons.ttf": "33b7d9392238c04c131b6ce224e13711",
"assets/packages/font_awesome_flutter/lib/fonts/fa-solid-900.ttf": "04f83c01dded195a11d21c2edf643455",
"assets/packages/font_awesome_flutter/lib/fonts/fa-regular-400.ttf": "f3307f62ddff94d2cd8b103daf8d1b0f",
"assets/packages/font_awesome_flutter/lib/fonts/fa-brands-400.ttf": "17ee8e30dde24e349e70ffcdc0073fb0",
"assets/packages/u_i_library_3c2hbt/assets/audios/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/packages/u_i_library_3c2hbt/assets/jsons/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/packages/u_i_library_3c2hbt/assets/rive_animations/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/packages/u_i_library_3c2hbt/assets/images/hospital.png": "85cbf4a63919823cebb4767cb520fda5",
"assets/packages/u_i_library_3c2hbt/assets/images/leaf-svgrepo-com_1.png": "1fd2b92ba9995e00564d46d298a60916",
"assets/packages/u_i_library_3c2hbt/assets/images/avatar-model.png": "305350be5f45c74dfc355bba8b1d7b11",
"assets/packages/u_i_library_3c2hbt/assets/images/139921.jpg": "f408af82f9128aaa03a785ab4f309525",
"assets/packages/u_i_library_3c2hbt/assets/images/designkit_cover.png": "1ec905112a6613f8c0a3e8235e1121a9",
"assets/packages/u_i_library_3c2hbt/assets/images/125880.jpg": "9f0c7a1dde1f9ad5add2ce532bcbe535",
"assets/packages/u_i_library_3c2hbt/assets/images/49661308_9290536.jpg": "4c52ade1499847676b309e07a4f7bfc8",
"assets/packages/u_i_library_3c2hbt/assets/images/data-widgets.png": "9a4c8ab98a7155454ca124c3067f8d97",
"assets/packages/u_i_library_3c2hbt/assets/images/provider-id-logo.png": "4188f79b4ace2b65bdb1515a02d296c0",
"assets/packages/u_i_library_3c2hbt/assets/images/Public.png": "c065df55f083b2426d575aa25ed42d42",
"assets/packages/u_i_library_3c2hbt/assets/images/medicine-shopping.png": "009da6a59a996ccd0299b940c6079cf4",
"assets/packages/u_i_library_3c2hbt/assets/images/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/packages/u_i_library_3c2hbt/assets/images/Private.png": "a2a8391a5a6c4c93b0f80fd17b0d2b97",
"assets/packages/u_i_library_3c2hbt/assets/images/star-svgrepo-com_2.png": "60e613d5fe398f02909aaf6ac4f15e8d",
"assets/packages/u_i_library_3c2hbt/assets/images/image-placeholder.png": "2153587a853ba48f86c530ba1b7de227",
"assets/packages/u_i_library_3c2hbt/assets/videos/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/packages/u_i_library_3c2hbt/assets/pdfs/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/packages/u_i_library_3c2hbt/assets/fonts/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/AssetManifest.bin": "787d01c79fe698544f1ab92c0f9869c6",
"assets/fonts/MaterialIcons-Regular.otf": "adab2779ff3c72ed6c5120111c8b6788",
"assets/assets/audios/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/jsons/Order_Confirmed.json": "080c1e1f6ecb50a1f40bacefc3961377",
"assets/assets/jsons/random.json": "77568201ff3640fec4acb4c36c676b61",
"assets/assets/jsons/Food.json": "d30665c4e7bcbafc253ff1974c482ac3",
"assets/assets/jsons/dice.json": "98d3ccd5a2f529fe3be10d30ded172c1",
"assets/assets/jsons/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/jsons/Hot_Smiling_Coffee___Good_Morning.json": "681467149eb477ccbf379ac256230404",
"assets/assets/rive_animations/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/images/slip.jpg": "6dfa2d76aa30f62707e36fb2fc96a602",
"assets/assets/images/Buy.png": "4c0fae2b02fc533896d6d985553b852c",
"assets/assets/images/Green%2520Tea.png": "e13e2b8ce1a294fd0b2307e5a870e9b8",
"assets/assets/images/correct.png": "a108a07473df6c7e0452ff3f0382372a",
"assets/assets/images/favourite_empty.png": "c200fa9af7844ca98ffd0c4a04c0b4b1",
"assets/assets/images/Coffee3d.png": "d67ff278d38c1e2ff0b5ff88d5b9d77e",
"assets/assets/images/coffee.png": "6561c93c117cac4d3e0ad063cfb76b5f",
"assets/assets/images/gallery.png": "cf2dae503ebe450bd9fd62ead1695362",
"assets/assets/images/Bread.png": "fe587285633c084f5123fbf0b4c7c937",
"assets/assets/images/order.png": "2d68c9eece8e4ef1c2406d33f69293ea",
"assets/assets/images/search1.png": "8d3623c256aba6af4fa4e17f1a8ac580",
"assets/assets/images/subcate_drink1.png": "08bab33e85930d7e0f22a38076c407b8",
"assets/assets/images/Hot%2520Chocolate.png": "c0cac1fd7ab1f5913cf2e1fd54eb5fbd",
"assets/assets/images/banner1.png": "599f9b77993fd5ac16cd83bdce4b4fdf",
"assets/assets/images/qrcode_payment.jpg": "30bc56cd509dd2d5e67dd6e840ea8b7b",
"assets/assets/images/Group_1171275531.png": "31961c00a2f0f248749b23717eb84fb1",
"assets/assets/images/promotion.png": "df1d433dfa17042c2ba95a1ba6a0eed9",
"assets/assets/images/deo4.png": "ac819c1cd2f8e9c3d2e7360e652306e4",
"assets/assets/images/coffee_shot.png": "e0a901541fb855b7c32cf15f2d4eb1db",
"assets/assets/images/Radio_button.png": "23b1d2d896b7f064eb1343d67bb31ce7",
"assets/assets/images/Onboarding_1.png": "937741a194b0583cfd1c7d1291b0d406",
"assets/assets/images/Bag_3.png": "1d11432a498f2d93c6d0790091226cb1",
"assets/assets/images/background_sub.png": "d99f12715ade1273003d8c14ef101a08",
"assets/assets/images/Onboarding_3.png": "045550f242020cd73f8dc19e471d607d",
"assets/assets/images/app_launcher_icon.png": "8fc782d87509e97649c824c4922e226e",
"assets/assets/images/payment.png": "270571a0e8700db1a22da86690a605db",
"assets/assets/images/Onboarding_2.png": "34276f7e7ba8b7edcaf06e18bffb9c88",
"assets/assets/images/background.png": "adae2c6b389faaf101532bac5097e46e",
"assets/assets/images/veg4.png": "f4eb7f3f748ac6fe671b69f1eb39c776",
"assets/assets/images/masala1.png": "a447093567efff506ab8294286ab5741",
"assets/assets/images/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/images/Splash.png": "00ade3c1f7302836d1e83b760650a35f",
"assets/assets/images/Chamomile%2520Tea.png": "266898ff41cf32410bcd045f72143f0f",
"assets/assets/images/newarrival.png": "0fd0377389f2f300f0cdfda64fff9d47",
"assets/assets/images/menu/menu_27.jpg": "845936764fe650ddcd310ebb7d8c3dcd",
"assets/assets/images/menu/menu_26.jpg": "e5a24be8d3c5c88ebcac7089ffe7a15c",
"assets/assets/images/menu/menu_24.jpg": "17a6ba64971bf7c89a75f05273172c79",
"assets/assets/images/menu/menu_30.jpg": "8d8b67c618651437a78140ce4c2a8c32",
"assets/assets/images/menu/menu_18.jpg": "acfac0a8eae4fedc1484ccda9ff47c5b",
"assets/assets/images/menu/menu_19.jpg": "638c31e8c2224f46a4273c890b7cc224",
"assets/assets/images/menu/menu_25.jpg": "608af7e435afff1d474353a18cf56424",
"assets/assets/images/menu/menu_09.jpg": "6800439a570aac518722310d446933bd",
"assets/assets/images/menu/menu_21.jpg": "7dcbce799672a880fa4f946352d65485",
"assets/assets/images/menu/menu_20.jpg": "f7ee358abd99d7eb0cdf829a9b452f18",
"assets/assets/images/menu/menu_08.jpg": "8d4a8b123a00d0d99f4a0d9d927747b2",
"assets/assets/images/menu/menu_22.jpg": "714fde64a2eeb4eda890dd3cb41b3802",
"assets/assets/images/menu/menu_23.jpg": "24e5eaab271e97babfdd88405e3b043e",
"assets/assets/images/menu/menu_12.jpg": "f9abac97912e90ee9d38e04ea3c30c6c",
"assets/assets/images/menu/menu_06.jpg": "d8b7c74e24b3b6e1e9e36d8b66291f80",
"assets/assets/images/menu/menu_07.jpg": "4fbb1a7b9cbbe45b87441e6f5822acba",
"assets/assets/images/menu/menu_13.jpg": "88c214249533b0d8741f7c3f177ca883",
"assets/assets/images/menu/menu_05.jpg": "3c834fe174404a56cab83bff40544e6f",
"assets/assets/images/menu/menu_11.jpg": "ae01fd1205cdf10663542e18ffdc1e94",
"assets/assets/images/menu/menu_10.jpg": "2a6c4e1f8b473d834302f0c11a2b68ec",
"assets/assets/images/menu/menu_04.jpg": "74b6a860a3b9de56925e2719fc1f0a79",
"assets/assets/images/menu/menu_28.jpg": "6df6d18fd2cec054aa4efe8389a2d741",
"assets/assets/images/menu/menu_14.jpg": "b5e7b94d1cc0d49222aa690f66bbc205",
"assets/assets/images/menu/menu_15.jpg": "ac42b6020e0c967478ad84a0a135479e",
"assets/assets/images/menu/menu_01.jpg": "1ad05182d6516d0ac9b8b325fde4248f",
"assets/assets/images/menu/menu_29.jpg": "0a64faedd3b6835f27f2a1485405eb6f",
"assets/assets/images/menu/menu_17.jpg": "c3d354efb65986e80c448df8495baef6",
"assets/assets/images/menu/menu_03.jpg": "ba62b014f3350d041fb534e62329d879",
"assets/assets/images/menu/menu_02.jpg": "cbccda1fc85a97e556a750fdb7cecf13",
"assets/assets/images/menu/menu_16.jpg": "f09bf3c9b731e27ac3c4a6d6bf63e82d",
"assets/assets/images/BannerMetaherb.png": "1c2daa5f49729a4e101783762607e2b4",
"assets/assets/images/metaherb_logo.png": "1c0cf75a5e366e4237f9528f8b594e76",
"assets/assets/images/back_icon.png": "d9a8269155ae8c9fbc1f34a8d7795e85",
"assets/assets/images/background_recom.png": "c034dfa46e7e14a0af7b75c1a6d5c58b",
"assets/assets/images/detail.png": "a869bb713aea28a8a22dd420fb303f52",
"assets/assets/images/Radio_button_(3).png": "c3e260f44eeef0c6e4485a8c6fe42a52",
"assets/assets/images/Ticket_Star.png": "97ce9f73bf9509baec21f4a3db557de7",
"assets/assets/images/feedback.png": "5cf7133efd52a604d18e2edbb61e3023",
"assets/assets/images/Strawberry%2520Smoothie.png": "3b9fabfc4a346195c75c5f6418149bf0",
"assets/assets/images/notification.png": "0f3dfbee29a30f7789f1a6efb0ab873d",
"assets/assets/images/correct(3)_1.png": "5917e4178921f68fb39ca4248edd2f23",
"assets/assets/images/error_image.png": "3966de194d2480a8fbf2e70b8528e2d5",
"assets/assets/videos/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/pdfs/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/fonts/Satoshi-Bold.otf": "4a6fdcfc68ad464e8a9811e4edcacf00",
"assets/assets/fonts/Basket.ttf": "2fc4edd82b671c67e9a0cd562033757d",
"assets/assets/fonts/Satoshi-Regular.otf": "177a4dda04b52dedbd966942e932c5dc",
"assets/assets/fonts/favicon.png": "5dcef449791fa27946b3d35ad8803796",
"assets/assets/fonts/Order.ttf": "2eb6d17e0ca75e1eaf81ec47436a830d",
"assets/assets/fonts/Satoshi-Medium.otf": "378def5c1f4df7eb6554a88608893391",
"canvaskit/skwasm.js": "1ef3ea3a0fec4569e5d531da25f34095",
"canvaskit/skwasm_heavy.js": "413f5b2b2d9345f37de148e2544f584f",
"canvaskit/skwasm.js.symbols": "0088242d10d7e7d6d2649d1fe1bda7c1",
"canvaskit/canvaskit.js.symbols": "58832fbed59e00d2190aa295c4d70360",
"canvaskit/skwasm_heavy.js.symbols": "3c01ec03b5de6d62c34e17014d1decd3",
"canvaskit/skwasm.wasm": "264db41426307cfc7fa44b95a7772109",
"canvaskit/chromium/canvaskit.js.symbols": "193deaca1a1424049326d4a91ad1d88d",
"canvaskit/chromium/canvaskit.js": "5e27aae346eee469027c80af0751d53d",
"canvaskit/chromium/canvaskit.wasm": "24c77e750a7fa6d474198905249ff506",
"canvaskit/canvaskit.js": "140ccb7d34d0a55065fbd422b843add6",
"canvaskit/canvaskit.wasm": "07b9f5853202304d3b0749d9306573cc",
"canvaskit/skwasm_heavy.wasm": "8034ad26ba2485dab2fd49bdd786837b"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}

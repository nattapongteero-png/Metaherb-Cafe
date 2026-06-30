'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"flutter_bootstrap.js": "2bd8138ca86cf350a1622d183bc22e8b",
"version.json": "ae64911214985b31f024a004173f0a6c",
"index.html": "a8e58c5482df92a60cd984b829363e3e",
"/": "a8e58c5482df92a60cd984b829363e3e",
"main.dart.js": "3a73ec95867487d729ef5ef87287fdd7",
"flutter.js": "888483df48293866f9f41d3d9274a779",
"favicon.png": "2704101cb06ce66e2000356a312be25c",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/app_launcher_icon.png": "8fc782d87509e97649c824c4922e226e",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/error_image.png": "3966de194d2480a8fbf2e70b8528e2d5",
".git/config": "4468f17a406c3938f84a90a99c9790bc",
".git/objects/61/a8029d4979bc6c906a2353639aa7a76ce13a91": "c46650acf94f79676ce26a3778b1b814",
".git/objects/95/9987b2074b13ea82df2af01994a5455c0ae2c9": "4070be77f8f5075b9cb3fa6beead041d",
".git/objects/95/71d1d1e22df596754b968aaeada8503ade6f82": "c281a730357c47640027b5ccf835df68",
".git/objects/59/1da9b68df3b7125fa32627110faf754ec53891": "b68c36212be6d967133a007384aac848",
".git/objects/92/b24286d801cb118db5ff378aca92ef987fa954": "1fed45f8ce8389ca78e0965cd0b1a3d9",
".git/objects/68/f61c74a4684859d13f39bf71b8c038a8e31134": "3c8d6fa68c40792e316b24c3e5415b63",
".git/objects/57/66d31ffa88b4bb230e4d30c67a3f278c16a068": "53455f3471f13b23c8d73bb348f3b0db",
".git/objects/57/05e0e13a1a608dc3fb810fea5e1e3dd86a95a6": "bacad8c0e4a6591777ec23192d102cdf",
".git/objects/03/3a068e335463fd8879671b77a77abb58a1f144": "c2bdd2b7b6a75d45e28adca03b2cbb4f",
".git/objects/9b/87676b1ef2cda19812e81c994bc112b1b4a69b": "a2b75d8145098f955e5ecebf42af536d",
".git/objects/9b/3ef5f169177a64f91eafe11e52b58c60db3df2": "91d370e4f73d42e0a622f3e44af9e7b1",
".git/objects/9b/428788f38c1f704bb2bc3b52c1190ab2921704": "8b3bbb0559bf6e36d650c43eae75ec72",
".git/objects/9e/3b4630b3b8461ff43c272714e00bb47942263e": "accf36d08c0545fa02199021e5902d52",
".git/objects/04/0a5d21706039aebd851b6ab28d39b5a3ca6a7c": "2462c76d3fdb35c1e9c50df15dd7d509",
".git/objects/04/2829e676b7b977055bbbb708caeff96e0c1f7f": "67c90919e31c4340b458e285407f8d28",
".git/objects/6a/a5f823fc617f8a6b8c120bc8061f33f8297123": "61a41f94cb86fe41a8712028d64bbfa6",
".git/objects/35/13a83bb9bab6462ca8309e4b1d447ebba9cedd": "c526d444bf3ee0543b99436cafbaf8e4",
".git/objects/69/99280d97389dda4f0675b997914bf80445fd63": "7350018584ecd78e11f3ac46e331c848",
".git/objects/3c/a64e88f63008eace35a92e34e5953ad8857916": "2025127fa4859a0485dbac3ca4d0ee1e",
".git/objects/56/1ee96d6027cbc0547ab04aad7e0fc567d8b751": "7a47e1a30e83e9bf29a253f829e9deea",
".git/objects/56/0a1637f44eed82cc2437eb3bc95d0b1006ee6c": "7347d3b439013fe5ce0eaacb71aeb124",
".git/objects/51/9659631e7124e3780e650201ffa5a8e8928e5a": "fc1cb327e2e18406e4edd29c0328c2f5",
".git/objects/58/25cb972eb1b4a7702e6966f7f8f346920dcbc9": "d8875cc4416204f3b23e100bc6921bcd",
".git/objects/67/7ab5fe1fa842affa6760b9468d77a3ef02f3fd": "f162d8703d29d32a516881708c449554",
".git/objects/94/f548310ce287b066974f830eb25c7d1399ca12": "1ae1a6d3765b76f679a67e3942f82e18",
".git/objects/34/5ffef304e023257157aa07c3eadcc880f89848": "2f2c1a240233b2150e7c1266da958108",
".git/objects/34/67e03facffefbb982f7ce4b37ae730d99ab663": "7be33e4c87199fad9663db4a08f712b5",
".git/objects/34/ae784f16208edb456394393fbfdc10e4b621e8": "fad4b5bbe4ca45d9a25cf2df0315d4aa",
".git/objects/5a/f03efa0c2ab61974c4ae5e4daac7a8fb4b26cc": "22d7bbe52e38a52d6c89846155c289be",
".git/objects/5f/98ac5c48cc419a8e8cd2ee83176a0fdcc5b87b": "2474f0878d1e3b3dc34cdfa95814931e",
".git/objects/33/b87b1025138f1bee8aacfe3c1837e08ad40100": "b89bc56d9f49b7df04ed9f6958a313e3",
".git/objects/05/29eca2579395e9852bf2870c99fed5a60594c2": "5d762a0a54f9664a71ca896aad630c9c",
".git/objects/9c/4f9fff43c8647cffec1d791fdcfd0b48a812ed": "20f46357625b8063460708155807f5ff",
".git/objects/9c/5d630a08bc9030346a7f901b8ddfbdbb42bd2e": "32c26243e7f9485dce3590f28dde7df1",
".git/objects/b5/5b30ae3980fec512e8b2e21a2633b980746d52": "258caf81221854ea9d82711fae90e68b",
".git/objects/b5/6b4194d918f49014cb3f4466b51aaca1681806": "328a345f3a688307e155ebdbc5c2b207",
".git/objects/d9/5cce1e82f8a6d2f52a28502c46903ba7d1591b": "0ed14a9afabe34bb82ef207b346115c7",
".git/objects/d9/c2c42fd0feb3e7fc03733cf25ce78f55221087": "9eef4282ec9d1e28cdd039527908fc81",
".git/objects/ac/2e66b1be59aaa9b0107a48d238074fa0108bc7": "743ff457c121c24e5d55a2a641a2a221",
".git/objects/ac/134fdba78047cdd37f067075c4bfd2e31e0679": "61af618eb668e726eb2ace37046d6fe5",
".git/objects/df/9be05fb5464429f2efae4bea4d60e11bca15bb": "ad17e1e554c9a316cf078b449251e82f",
".git/objects/da/45ce633ee5e11693b8ca9b10867ef65337963c": "f335f53ce3e30888d2499604b29c5828",
".git/objects/da/0d5aa44a8c93eda469f7a99ed8feac32d5b19d": "25d25e93b491abda0b2b909e7485f4d1",
".git/objects/b4/e2e2e8006fd65a7b21b7c755ef27db4d2c234b": "fedb8f13b8735679ecd3ffb1c60b2a33",
".git/objects/a5/1795158fb462c07da07371e08ab61a864cff4e": "91ca6982f0eeed096f19f2ec40599f65",
".git/objects/bd/f148259cb5d626651fc0ef79a3dec08173bf21": "21792ee8cf70427c601ea3d542496878",
".git/objects/bc/227b15ce0a65cf006e48dcf0577496f7428525": "d33bad1e0fe73bdf5be53f0567d93f98",
".git/objects/ae/f972e85142054666236bd82b787f185017ec52": "276f1d3bb1cc07362595c963d7e6b444",
".git/objects/d8/8128adaad90d2fd7cdabe7b36eaaaed0d3a25b": "3d15963af0d77c1cd40702fb7c18fa93",
".git/objects/ab/44939dd4dd071f135a32bdba240773e1ce2dd0": "ef932ae6db353cec0d466817dfb15c36",
".git/objects/e5/071038e7da46322fb22deef0ca66e7f7613fe9": "e6c19cb095f7669eba394fa55588f1ed",
".git/objects/f3/2e581a14dfbf5ebfdc2476996e14d47d9fffd3": "682b74515733060cd288a7237a4e8150",
".git/objects/ee/9b14e7a072b1362b5f6643c406594e7cff3b63": "82017a5dd89406218226c60545875f76",
".git/objects/fd/2feddf26bd26505b387f1f5b34849997b232ae": "698796ff74604c166180c20a1b04b376",
".git/objects/f2/04823a42f2d890f945f70d88b8e2d921c6ae26": "6b47f314ffc35cf6a1ced3208ecc857d",
".git/objects/f2/349e20340ad00ba7ac16f7f173f2b6d1fa5a1a": "185b2401764cf13404af542acb392e69",
".git/objects/f5/72b90ef57ee79b82dd846c6871359a7cb10404": "e68f5265f0bb82d792ff536dcb99d803",
".git/objects/cf/aa32b8d607c51ed47f5c3dcb0d4ac96b71099e": "cec4c47bcd3abc2c6e8a2a80b2b27837",
".git/objects/ca/3bba02c77c467ef18cffe2d4c857e003ad6d5d": "316e3d817e75cf7b1fd9b0226c088a43",
".git/objects/e4/9e1ba3c3877d8f6b1e74046a1ebbc3918f55ab": "97f61e3478b472eabf367fb90dd9d431",
".git/objects/e4/a2d8409d6b4d3165fab97802746bf4cd2db6cd": "d47050c2d4754108ac2367d7f18e5612",
".git/objects/fe/3b987e61ed346808d9aa023ce3073530ad7426": "dc7db10bf25046b27091222383ede515",
".git/objects/fb/f89e457b560e19af7a4f4a27ce75c0e7372a5d": "08f6f3c316cae3c1b097dd0ec2eb8672",
".git/objects/ed/b55d4deb8363b6afa65df71d1f9fd8c7787f22": "886ebb77561ff26a755e09883903891d",
".git/objects/ed/e52aa5c2ac63ad631e27a30c1d2375e3e007f4": "807278a1c615b519ed9839e8ca95c7c3",
".git/objects/c1/da99863b8e626bd9dbfc92a809dd961d88ed69": "480813b5c0a0157b8573a4d159ad3ce5",
".git/objects/c6/897d6802711e55599efa0f1502418071a1ebaa": "7a7fde1bddccff2490c5aa1829091acb",
".git/objects/20/3a3ff5cc524ede7e585dff54454bd63a1b0f36": "4b23a88a964550066839c18c1b5c461e",
".git/objects/27/b735e06295cde68a0d56e30ff44b8169004234": "eb00c5ebe2206a2e2dd6a1f0930b532e",
".git/objects/4b/9264773003a0c8b55615006cc9a723a0068c7c": "b8f1820612932b33cfb58ab29cf42aa2",
".git/objects/11/b39b19eb7e22cd1b2d6500b7f34bec7fbd372b": "bf0d6b3dad8c3d82e5b3cb2156a2503f",
".git/objects/7d/46dee6bd648b7da60ba56218a221c5f1a6b77e": "b9a2a7025edb6510118b1157386518cf",
".git/objects/7d/40922a57e42cf1f8288aa4e3641c4bf5b0639d": "6377972ca5962457a66a723500a078dc",
".git/objects/29/f22f56f0c9903bf90b2a78ef505b36d89a9725": "e85914d97d264694217ae7558d414e81",
".git/objects/89/ef90c04cb3fdd950b3fd7ec892c9015e5ef1fe": "b25383af96f65378c5200c072cfade9e",
".git/objects/87/a140926f7c6682e6256dc6c1a61e652be480c9": "8b64868c559b2b91dbe7cb13a1458272",
".git/objects/1a/fccf259860e1e1cb8597b55a51a47ed9a5d2b4": "e5f3cab4daed0a43a1e4e46ecca0e5d5",
".git/objects/17/4b990ed6fb83169dc0208bc7cd9c085fdfc6b7": "cd4c1e22a26f68f0ca4e045b41657627",
".git/objects/17/61e01c531fc52e10879c5b500576a55c97ff0d": "ae9d79d7716c2933ddb9fbe13646d298",
".git/objects/8f/a8ba06b014bb40101c54b5befd4b6884664280": "7a2b6bbf9dd3fb32eacdec64e2207867",
".git/objects/8f/699cd2c3d6cc312e33424220fe47c517402119": "e22552ac8616cd20c0070a9497274482",
".git/objects/8a/aa46ac1ae21512746f852a42ba87e4165dfdd1": "1d8820d345e38b30de033aa4b5a23e7b",
".git/objects/7e/81c2233e787fcee7db58457b3d805ea2fe8c43": "eee2e0d9b68d2907a2c674fd082bc48a",
".git/objects/10/4fceb44610c247f751efaadcc7f9a10d34317f": "e1121cedb1934e45fba709781e3aefda",
".git/objects/10/b0118bfbf35484d382da15b2103b8b656fdfc9": "40ef63bf107daf0b30b7703453750da9",
".git/objects/4c/a876efe73d7554306edf38a8c5f2d9c334846b": "8d20a7c0930f71df8c1104bb81c22b37",
".git/objects/4d/bf9da7bcce5387354fe394985b98ebae39df43": "534c022f4a0845274cbd61ff6c9c9c33",
".git/objects/75/2417e0641fda5118d94ce796e4405b8a4e10db": "baf800ce42e39e48beeaba5e4a786eca",
".git/objects/81/045f7e1809544d0e8f22cff7ec5c458c4aea06": "b51603f40607da143dd9f8cc585afd91",
".git/objects/86/556e562df8c6faf172d3c66e7897721572230d": "0ae08bde41b80ff2a6c1543722ee4b53",
".git/objects/86/a0c058e94e6b9da641adab69992f29c160cf99": "bd3f76d13ff8206a15681bf9d1c64274",
".git/objects/72/7b4b41b4e7127da65deb80a6ba4285fce0c3f5": "d89677c234ac1b7e1b4040d77829531a",
".git/objects/2a/c02104b3163bc5c67f99b0c3090aa1842d1fc8": "eab8cd670164439acdf645271daced2a",
".git/objects/2f/f9ef8b87b54ff03386d8b244c19f42652da9fa": "a5fd261e13d51e2eaff93e64001ff25c",
".git/objects/88/75b4040365ba6428fe9e5b621a2cd8aae6c142": "9bd7aa5127c70a5ea1725de01e58f83f",
".git/objects/88/cfd48dff1169879ba46840804b412fe02fefd6": "e42aaae6a4cbfbc9f6326f1fa9e3380c",
".git/objects/9f/ae965e2afe43d2b75f7743d922ba6d666777c4": "546970277626276f72e4bf7e6df4df01",
".git/objects/9f/464098465dd3fe1fece79ef2ead84424b7b2f5": "754c1fbbf76b47be63590ec40546568a",
".git/objects/6b/9862a1351012dc0f337c9ee5067ed3dbfbb439": "85896cd5fba127825eb58df13dfac82b",
".git/objects/6b/26c0ec4f6053856cd12c978c9b4adf6d98ea7a": "c599f61b4693f4b235ff0375354583d1",
".git/objects/07/f951cf7a1284a6d9667ded3f27bfd9d8cb4977": "3a68bafcde06b453e5ed2ec34643b3fb",
".git/objects/07/17d53732adfeb2638ec833dd155641218038a3": "b6f608deda7d00f178e108a4ac8ac8b9",
".git/objects/38/c8477bb49953313597a1b2f2d38a5fc8325854": "ebe6f280fc9dd5d8eaedf5327f0cad0f",
".git/objects/6e/476c3387eba6f0238d4746bcdd1619f7b45aad": "cea05be59081eba239a8130b1dc8b435",
".git/objects/5d/67946aa6d688ca7185c5a9fd5a56dbaece8a46": "7a3fdff43a3e6910e04e32b68783cdfa",
".git/objects/91/863abc7703a1c6be01f884ee2072d143e62763": "f95df279eaca47b9f0021dd88dbde326",
".git/objects/65/dbbf3e25574311110e7530ffc807fa16f9abfc": "6d60c46f16cf19a00f57b217e87bd0df",
".git/objects/96/7a7f3bfe7bbc2eda1823055c534793c6c884f7": "c26f84416b9b11dbbb5002c68d69eff8",
".git/objects/3a/a7affc7166f39272a1d3dd5b6f1cffc92c8fc4": "978b51d26bb843ffed474428114a82c3",
".git/objects/54/3f2ca8192cc9ba0a18d5aa621e5dadb666b1a0": "76c2c8ea0eec2161b2c5634935a3ab23",
".git/objects/54/8a4ef1f47308c00f979a6e229719f61bc6b561": "ec26fd359aab611a8e402e3295bfefaa",
".git/objects/54/2b394950d88987fa03e3e91bb34023a6310bc5": "ac92caa8abb6bfc760d94c038c0e10ab",
".git/objects/98/79030120374126d1cd5a3879826c63b179d056": "76130022acb2f9aa3140a6e81e047254",
".git/objects/98/0d49437042d93ffa850a60d02cef584a35a85c": "8e18e4c1b6c83800103ff097cc222444",
".git/objects/53/9f8fc11df1a7e20f09aba847cf8aa65cb1ee31": "e9d4429d983ebffa42fc78fbd19f98db",
".git/objects/3f/9beb7f22ae53a92be8fef151a7a0977c7d205a": "a475a8eb8971f50f308c22af84de7e25",
".git/objects/30/62287900de29259346af1b01af312078f19943": "d6f465efff35581f5831b7213facd57b",
".git/objects/30/0efaefa7d2bd34a221ffad6d778922d14bceb1": "d50b8515ecf3b28528b1d55b9128382e",
".git/objects/6d/866eb0c584e859a202b6b38dc18a580ec5ac2c": "fb7ad09fe2497347e7ce037ec238d762",
".git/objects/01/db92f7065c924e339e926a55453fe0727ad887": "bbfd3832ac373a0e3e04036e76465b10",
".git/objects/55/a68d9d09bd6b39b9db8712296f8d7fc62b0ebb": "40415baa9e194a881d715452c09a8271",
".git/objects/bf/ab546754d0a3b334c4067d964e3883202f8d61": "4fac36aca3c608494fbe7b1ef072cc21",
".git/objects/d3/de92bc6c99c50599f8ef5ddd7a7ca88665a92c": "68123d7b7a7229160eb710766804d377",
".git/objects/d3/973f2ca6ed9b5abccd447785721546643b7682": "d1e2afa399f96df8492bcddcced2cd81",
".git/objects/d4/3532a2348cc9c26053ddb5802f0e5d4b8abc05": "3dad9b209346b1723bb2cc68e7e42a44",
".git/objects/d4/56a80baecd06648a1f92f5dd26b82d323c2afd": "258805ae3e52a2c199c6d2ead4f19220",
".git/objects/a0/30d04fca5e7bfc121eed238baf4e056b17a9b7": "dd8195ef30c85fb899b5d46f3660a7f9",
".git/objects/dd/aadc053160cc3dfb93b080afc62e94e48519b3": "3b6174513a85ef96b05de5bd70c806eb",
".git/objects/dc/5005b34febba52c3e07cb68df06d24423942bc": "ed3949b664339a54273a7743af30a095",
".git/objects/b6/b8806f5f9d33389d53c2868e6ea1aca7445229": "b14016efdbcda10804235f3a45562bbf",
".git/objects/d5/b52f5ea9a2686c79a9b0801223981e2b8381d5": "7997b2bf1bd941ba1a41873f66b8ea6e",
".git/objects/d2/40d418557286cefcdb9d0a556f79759ff2134d": "4e8c4d212e20e7be989a7e3132031046",
".git/objects/b7/49bfef07473333cf1dd31e9eed89862a5d52aa": "36b4020dca303986cad10924774fb5dc",
".git/objects/db/74615b01f004327b9d34233defcbea1fc824e4": "0e0daf893791a3fd3f590f0d013b37d7",
".git/objects/b0/857da3ccb64566cdfa3a0188e7267549b5217a": "b99279ff04c75cc96df301908c57839a",
".git/objects/a6/59e00463e0ed62a497a207126495512bf62fee": "1b9c3a5403c57bd6db85d23b5ef8741a",
".git/objects/a1/6d66ccb9338998daa5c2cc5afda76316be8940": "3a3ff0c3603f3c95601e8d22c3db4351",
".git/objects/c3/10c0db7f3ec015fbe021049035ad5329b79f99": "15ebd9b4eb98d03449ce39efe068b732",
".git/objects/c3/30173518a801a4580bbb8999ac9bf9df7e10ba": "b064e5936980e2398afb6ad9f645a6cb",
".git/objects/c4/016f7d68c0d70816a0c784867168ffa8f419e1": "fdf8b8a8484741e7a3a558ed9d22f21d",
".git/objects/ea/fe6ff5de7aaed4dd39c4e8b0bdcc27514574cc": "873cf3266ab859ed9da0a77421beeafd",
".git/objects/cd/c2a985c69be6a6128ddc93896e004faf03b57b": "b4a04bec17977d6d4b503ac58b975b72",
".git/objects/e6/9de29bb2d1d6434b8b29ae775ad8c2e48c5391": "c70c34cbeefd40e7c0149b7a0c2c64c2",
".git/objects/e9/94225c71c957162e2dcc06abe8295e482f93a2": "2eed33506ed70a5848a0b06f5b754f2c",
".git/objects/e9/6daef77ead4231193160178f254533223d7ee9": "0caf7b9d70a77dd705b0b61e4bc3a968",
".git/objects/f1/cf827822a856af5871dc7bc7ca1c8ca641e929": "3135378e62c829f1f0bc9fb1da15cfde",
".git/objects/cb/7e9989f9a19437eb53ed94097d973f3b48a60b": "aca4cf104687c63d4fd68a1b26863f79",
".git/objects/f8/6d7a3c493e1626594daefb5fd6d69c69738203": "69d0dada00128ba972f5a2f5422bd81a",
".git/objects/ce/26ff9ff8c07aa90efdec41e482386fcaab287e": "cdc3cf230bd0670de50fdbd354fb7e3e",
".git/objects/e0/174a8a69c8cd798c3ab087ad90312462db60fe": "f1f375a48b4484be5621a53cc0334b20",
".git/objects/e0/80598e1e151ac388a2b5eeb74747fe7ac98168": "b10ebe3212f859b74745ec6568211c8f",
".git/objects/e0/ba257810f08d7b93fe187aeddc3341af81a66c": "cd3ca46a17b1fac7e6a886baf40685e0",
".git/objects/79/6e03aabf99259b5ba73cdb7a301cd23c0001ff": "ec9c5a26158d974b6754f8ed582d138e",
".git/objects/2d/a271a8ceef72c502e8fd157c135c1e13c7a945": "9475b5d00572b82d2a3a251058ce8610",
".git/objects/77/dcf4b8b6d0422e162f0681457b68969212dd41": "dab8b86c9ae292666e2807b2058ed3d4",
".git/objects/77/f7d6604840645c6293002c821c0fd836d54a3d": "ce3cd059253df8753a9a3487b32c9c89",
".git/objects/70/21604252410cef70f55bf515c1a1424c7839e8": "1e641983daccb4ef543ca8dc32c3bce3",
".git/objects/4f/801e972c4af040e713c1fbe3c5fb3abfffec33": "0e217931499d837bfabc5906ee5169d4",
".git/objects/4f/fbe6ec4693664cb4ff395edf3d949bd4607391": "2beb9ca6c799e0ff64e0ad79f9e55e69",
".git/objects/4f/18823a3d4e175db995e5f2f7c679e16d308aef": "f019fa05057a137213fe13f8935e4ec9",
".git/objects/8d/a0755b96dde84628075f946fb6a2ff20b96c42": "013d8d0f4bea4c0bb6dc783f90286340",
".git/objects/12/adb3f4fed9a70df0daca8339f080edca87aac2": "86411cca5c698b16e39db5d04fcf5ef2",
".git/objects/12/7cb2a65d36c698a71147f261d5fbccb0190cf8": "7ac6c3b31af1b6b8b7dd95a05e53ce91",
".git/objects/8c/25fa3b60e2d08b6a4aae315aa09e29cdd00aea": "2ab9dcf1c1c4b200a96216d4f394430c",
".git/objects/85/8b8119e43cd58c86d157fa698501b981696dc7": "36aa17db8552d3b159e6300d4afc0660",
".git/objects/71/cb2529e596d8938eadf352262ea7f679bf5429": "818c9fcef91e4a3d34b309ae5634500f",
".git/objects/40/9cb78828044fc876589d5eb2d7b70979bf84cc": "7e2f46a7c6eb5ec6da49a6c4844074ae",
".git/objects/2e/3baf97478a3610828b65fc6a798874b3d9215b": "0c30249c0a8ccc64509e3dd9655094ee",
".git/objects/2e/16a68da97be39cfc3e4db45bc6e4f69f2ae0b0": "891df491884df133271888977da1bfb1",
".git/objects/78/a76338bed028ff070c41d400a5c485ed1e53b3": "0de1ba1ee94d88742ab44f99c69af1a2",
".git/objects/78/73aa27e8f0726d41fc720e23012de775d0a845": "277666f2ecab13c606a4508d30d08884",
".git/objects/78/36728975d68016a655458da4dc572b69a8120e": "b1e46edc00e2db1cdf263ff0999ae73d",
".git/objects/13/0652a725f0c9a79012db9e7c22cd21c6f9cb89": "bedc425777bec1f9e97f29ce57da5906",
".git/objects/13/01a27ab667bfe33fed14c44f6540deb2d3e110": "15fd6ad4eb9126c1d6d9b943d4ed25f2",
".git/objects/7a/6c1911dddaea52e2dbffc15e45e428ec9a9915": "f1dee6885dc6f71f357a8e825bda0286",
".git/objects/7a/75bc6d7135bc714c1df1c37bae57b5f0a926e7": "33333e18f08cde9886f3c8fbcfdc822f",
".git/objects/22/380f7266c9cc92ca68184e541c5c31ee24516b": "0d7005abbc7138b419153fb0b746e455",
".git/HEAD": "5ab7a4355e4c959b0c5c008f202f51ec",
".git/info/exclude": "036208b4a1ab4a235d75c181e685e5a3",
".git/logs/HEAD": "b1383e1146418aeda9dc030f0e3f3fc0",
".git/logs/refs/heads/gh-pages": "b1383e1146418aeda9dc030f0e3f3fc0",
".git/logs/refs/remotes/origin/gh-pages": "40fbadf28465d9f55fb8d13f29a88b53",
".git/description": "a0a7c3fff21f2aea3cfa1d0316dd816c",
".git/hooks/commit-msg.sample": "579a3c1e12a1e74a98169175fb913012",
".git/hooks/pre-rebase.sample": "56e45f2bcbc8226d2b4200f7c46371bf",
".git/hooks/pre-commit.sample": "305eadbbcd6f6d2567e033ad12aabbc4",
".git/hooks/applypatch-msg.sample": "ce562e08d8098926a3862fc6e7905199",
".git/hooks/fsmonitor-watchman.sample": "a0b2633a2c8e97501610bd3f73da66fc",
".git/hooks/pre-receive.sample": "2ad18ec82c20af7b5926ed9cea6aeedd",
".git/hooks/prepare-commit-msg.sample": "2b5c047bdb474555e1787db32b2d2fc5",
".git/hooks/post-update.sample": "2b7ea5cee3c49ff53d41e00785eb974c",
".git/hooks/pre-merge-commit.sample": "39cb268e2a85d436b9eb6f47614c3cbc",
".git/hooks/pre-applypatch.sample": "054f9ffb8bfe04a599751cc757226dda",
".git/hooks/pre-push.sample": "2c642152299a94e05ea26eae11993b13",
".git/hooks/update.sample": "647ae13c682f7827c22f5fc08a03674e",
".git/hooks/push-to-checkout.sample": "c7ab00c7784efeadad3ae9b228d4b4db",
".git/refs/heads/gh-pages": "561dbcf2fe4948e807cbf03d83f166f3",
".git/refs/remotes/origin/gh-pages": "561dbcf2fe4948e807cbf03d83f166f3",
".git/index": "d3befdaab8d27c9897332a4ca4922008",
".git/COMMIT_EDITMSG": "6b7be18a9998521c0fdc3ad016720c0e",
"assets/AssetManifest.json": "eed5167a29e23c274fe608cb2396f8ef",
"assets/NOTICES": "c71d6fbfed385cc0cfba167af63e5978",
"assets/FontManifest.json": "12705620c80918ccc2f7ed728e694c91",
"assets/AssetManifest.bin.json": "ae0b53cc24a7c51d3e0c06a1f76c707e",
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
"assets/AssetManifest.bin": "03d6930c767433d9fa5c85f4ab053234",
"assets/fonts/MaterialIcons-Regular.otf": "4528585cdc11121d919a3ad8fcc30bd3",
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
"assets/assets/images/menu%2520cafe/dessert/Bakery/Oreo%2520Whipped%2520Cream%2520Croffle.png": "fe9c0b08d1d791ed3aea6aaf712397f6",
"assets/assets/images/menu%2520cafe/dessert/Bakery/Egg%2520Trat.png": "f2c1598e136cdaf95823f69e73e76f46",
"assets/assets/images/menu%2520cafe/dessert/Bakery/Blueberry%2520Croffle.png": "8fe3491a838f27fd5799db2c3c48818b",
"assets/assets/images/menu%2520cafe/dessert/Bakery/Blueberry%2520Cream%2520Cheese%2520Croffle.png": "8fe3491a838f27fd5799db2c3c48818b",
"assets/assets/images/menu%2520cafe/dessert/Bakery/Muffin.png": "36e91516ae3cdb37c413137e64424858",
"assets/assets/images/menu%2520cafe/dessert/Bakery/Mini%2520Donuts.png": "6fb532ab600623d36309f6c5f698e9e7",
"assets/assets/images/menu%2520cafe/dessert/Bakery/Strawberry%2520Banana%2520Whipped%2520Cream%2520Croffle.png": "bd9775efd467fe48fbd5dc8796bedae4",
"assets/assets/images/menu%2520cafe/dessert/Bakery/Mixed%2520Fruit%2520Whipped%2520Cream%2520Croffle.png": "070e637a7788306279939237121236f7",
"assets/assets/images/menu%2520cafe/dessert/Bakery/Brownie.png": "ec05c1c024ccc939ff69787520621ddf",
"assets/assets/images/menu%2520cafe/dessert/Thai%2520Desserts/Khanom%2520Chan.png": "11c107f0e9ed19a67384cc688b4261bc",
"assets/assets/images/menu%2520cafe/dessert/Thai%2520Desserts/Khanom%2520Piak%2520Pun.png": "c948c0d877099bffb430b8aef7f3d905",
"assets/assets/images/menu%2520cafe/dessert/Thai%2520Desserts/Coconut%2520Jelly.png": "50e049f71390a90a18ae8e68a0f8f39e",
"assets/assets/images/menu%2520cafe/drink/Milk/Caramel%2520Milk.png": "2a509e539c6fe8186ab26aa97318b5ce",
"assets/assets/images/menu%2520cafe/drink/Milk/Iced%2520Cocoa.png": "dcc8b2b6779fb29895a62ae3375c956c",
"assets/assets/images/menu%2520cafe/drink/Milk/Coconut%2520Milk.png": "4bc87f74f004f602541aa782798ae512",
"assets/assets/images/menu%2520cafe/drink/Milk/Sweet%2520Potato%2520Milk.png": "47761f46e22ff45243196c33c694fb83",
"assets/assets/images/menu%2520cafe/drink/Milk/Butterfly%2520Pea%2520Latte.png": "a9288a812d86dc628afe6d2e34b866db",
"assets/assets/images/menu%2520cafe/drink/Milk/Pink%2520Milk.png": "4c3bc4eb2e0645c53dc4dd536868d8f9",
"assets/assets/images/menu%2520cafe/drink/Milk/Strawberry%2520Milk.png": "f0b2c321813869d53c801ae1f90113fe",
"assets/assets/images/menu%2520cafe/drink/Milk/Mint%2520Dark%2520Cocoa.png": "357f9ef8eef5e6394c81b36c73b73164",
"assets/assets/images/menu%2520cafe/drink/Soda/Red%2520Lime%2520Soda.png": "4ddc3c01466c6ac2783459019f892171",
"assets/assets/images/menu%2520cafe/drink/Soda/Pure%2520Matcha%2520Lemon%2520Soda.png": "f3c15cb62f56f0e8acb5f62d77a74e6e",
"assets/assets/images/menu%2520cafe/drink/Soda/Honey%2520Lemon%2520Soda.png": "84b3ea06e7f2c3ca2e186e3e4d966bac",
"assets/assets/images/menu%2520cafe/drink/Soda/Plum%2520Soda.png": "26315094f5c177007f5ceaa350e415cc",
"assets/assets/images/menu%2520cafe/drink/Soda/Lychee%2520Soda.png": "70b0fd1bc3c61a46748d1f2d244634d6",
"assets/assets/images/menu%2520cafe/drink/Soda/Rose%2520Soda.png": "3d7f880679bdd211562e9aebe2d2c376",
"assets/assets/images/menu%2520cafe/drink/Soda/Blue%2520Hawaii%2520Soda.png": "c92937e42bca42613f063be62c530efc",
"assets/assets/images/menu%2520cafe/drink/Soda/Butterfly%2520Pea%2520Lemon%2520Soda.png": "a78943e4b2673995323bfdd724254867",
"assets/assets/images/menu%2520cafe/drink/Soda/Pineapple%2520Soda.png": "08d50fd191e945e31d906a133bd48a9b",
"assets/assets/images/menu%2520cafe/drink/Soda/Strawberry%2520Soda.png": "a3787be72c962bff1801b98a82faa330",
"assets/assets/images/menu%2520cafe/drink/Soda/apple%2520soda.png": "cb5221af9949b977845cae60704a4dbc",
"assets/assets/images/menu%2520cafe/drink/Tea/Green%2520Tea%2520Coconut.png": "085995f715b1205c896bfbb3b3741e1d",
"assets/assets/images/menu%2520cafe/drink/Tea/Green%2520Tea.png": "d2421cdc64c47ad53826436ad325dda8",
"assets/assets/images/menu%2520cafe/drink/Tea/Iced%2520Lemon%2520Tea.png": "a8f47c1eb666c834ed92473270b1a98c",
"assets/assets/images/menu%2520cafe/drink/Tea/Jasmine%2520Milk%2520Tea.png": "835f7d3c7c0dd2f03a3c22774301deee",
"assets/assets/images/menu%2520cafe/drink/Tea/Camellia%2520Milk%2520Tea.png": "86821c46ad28e5c9d0a2b7950f4e35ed",
"assets/assets/images/menu%2520cafe/drink/Tea/Pure%2520Matcha.png": "5acc0e0cef63169928563f9e46e746f3",
"assets/assets/images/menu%2520cafe/drink/Tea/Thai%2520Tea%2520Coconut.png": "509785a7a7d5bf9757aeda1c96d32e4c",
"assets/assets/images/menu%2520cafe/drink/Tea/Green%2520Tea%2520Latte.png": "cd14eaabed271fb7e1975c4bf2298b7b",
"assets/assets/images/menu%2520cafe/drink/Tea/Iced%2520Black%2520Tea.png": "ef0a40d7d458f8ac3cdc7431e247a5ed",
"assets/assets/images/menu%2520cafe/drink/Tea/Osmanthus%2520Milk%2520Tea.png": "2f5bd5c8120f5b5886e16b050a60a2f8",
"assets/assets/images/menu%2520cafe/drink/Tea/Assam%2520Milk%2520Tea.png": "ff8c1517a167e005392b8a353e3c5323",
"assets/assets/images/menu%2520cafe/drink/Tea/Iced%2520Honey%2520Lemon%2520Tea.png": "0188fa0aa590d0b27663160dd75c33cb",
"assets/assets/images/menu%2520cafe/drink/Tea/Pure%2520Matcha%2520Coconut.png": "bfaaa7927625edb5e73f84e198436e2d",
"assets/assets/images/menu%2520cafe/drink/Tea/Thai%2520Tea.png": "3ea3649febe45d7fe2f9a88662db9115",
"assets/assets/images/menu%2520cafe/drink/Coffee/Hot%2520Americano.png": "9e84ea4c929c9bb42f8652b9ab0113b9",
"assets/assets/images/menu%2520cafe/drink/Coffee/Iced%2520Orange%2520Americano.png": "ea1c2b51c6bd7f6b7044fed42c88f188",
"assets/assets/images/menu%2520cafe/drink/Coffee/Iced%2520Coconut%2520Latte.png": "4809da9379f1efc0d2c2e94ac368810e",
"assets/assets/images/menu%2520cafe/drink/Coffee/Iced%2520Americano.png": "9f2ea3c939ee09e5829638f3c2521c22",
"assets/assets/images/menu%2520cafe/drink/Coffee/Hot%2520Mocha.png": "a94a9513312a14833a34019750fc946b",
"assets/assets/images/menu%2520cafe/drink/Coffee/Black%2520Coffee.png": "c8b567e40deccae1b5a46b06854966e4",
"assets/assets/images/menu%2520cafe/drink/Coffee/Iced%2520Caramel%2520Macchiato.png": "b575ae0c955fdda24838bbc4976a5074",
"assets/assets/images/menu%2520cafe/drink/Coffee/Iced%2520Coconut%2520Americano.png": "f51d3e4cf1e898954b33c0c039488619",
"assets/assets/images/menu%2520cafe/drink/Coffee/Iced%2520Yuzu%2520Americano.png": "bf70859dcee30dc1db9809b6543b5a42",
"assets/assets/images/menu%2520cafe/drink/Coffee/Iced%2520Mocha.png": "f4004b8644ddcd326abae0d5e78f6d53",
"assets/assets/images/menu%2520cafe/drink/Coffee/Black%2520Honey%2520Lemon.png": "50fb1915841e17a2242da4394ffd6da1",
"assets/assets/images/menu%2520cafe/drink/Coffee/Hot%2520Espresso.png": "45bcef05c6a147bbad39dd2148dae819",
"assets/assets/images/menu%2520cafe/drink/Coffee/Iced%2520Cappuccino.png": "f01407dd9e504f3dadeccb80a8bcb009",
"assets/assets/images/menu%2520cafe/drink/Coffee/Hot%2520Cappuccino.png": "b3173d8b4842da6d0e9b339ef8dc1754",
"assets/assets/images/menu%2520cafe/drink/Coffee/Iced%2520Espresso.png": "4992bace14756060ceed32f5efc35389",
"assets/assets/images/menu%2520cafe/drink/Coffee/Iced%2520Latte.png": "2c61d6f771f285ebaf9dbf7404476110",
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
"assets/assets/images/BannerMetaherb.png": "410163ed7fe318400d0025750abe8ec3",
"assets/assets/images/metaherb_logo.png": "1c0cf75a5e366e4237f9528f8b594e76",
"assets/assets/images/back_icon.png": "d9a8269155ae8c9fbc1f34a8d7795e85",
"assets/assets/images/background_recom.png": "c034dfa46e7e14a0af7b75c1a6d5c58b",
"assets/assets/images/herb-leaf-b.png": "27d08db73161994fade252838d1d3284",
"assets/assets/images/herb-leaf-c.png": "60fb4de38ada8872d298ffedf787e67e",
"assets/assets/images/detail.png": "a869bb713aea28a8a22dd420fb303f52",
"assets/assets/images/Radio_button_(3).png": "c3e260f44eeef0c6e4485a8c6fe42a52",
"assets/assets/images/Ticket_Star.png": "97ce9f73bf9509baec21f4a3db557de7",
"assets/assets/images/feedback.png": "5cf7133efd52a604d18e2edbb61e3023",
"assets/assets/images/Strawberry%2520Smoothie.png": "3b9fabfc4a346195c75c5f6418149bf0",
"assets/assets/images/herb-leaf-d.png": "d3ac641cdcdbb4a87fbca17e923f9eb1",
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

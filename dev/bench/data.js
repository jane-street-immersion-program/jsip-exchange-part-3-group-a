window.BENCHMARK_DATA = {
  "lastUpdate": 1783433150189,
  "repoUrl": "https://github.com/jane-street-immersion-program/jsip-exchange-part-3-group-a",
  "entries": {
    "Order book benchmark": [
      {
        "commit": {
          "author": {
            "email": "abauer@janestreet.com",
            "name": "Aaron Bauer",
            "username": "awilliambauer"
          },
          "committer": {
            "email": "abauer@janestreet.com",
            "name": "Aaron Bauer",
            "username": "awilliambauer"
          },
          "distinct": true,
          "id": "59ba51a841f72933d5c1a00bce5f7ba9de929a8f",
          "message": "github actions",
          "timestamp": "2026-06-29T08:45:39Z",
          "tree_id": "f7004ba9d4d7d0c64be978e8a80aa4249bc612c4",
          "url": "https://github.com/jane-street-immersion-program/jsip-exchange-part-3-group-a/commit/59ba51a841f72933d5c1a00bce5f7ba9de929a8f"
        },
        "date": 1782723102164,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "find_match (n=10)",
            "value": 25.309579584717273,
            "unit": "ns"
          },
          {
            "name": "find_match (n=50)",
            "value": 26.963719452316468,
            "unit": "ns"
          },
          {
            "name": "find_match (n=100)",
            "value": 27.43609796012506,
            "unit": "ns"
          },
          {
            "name": "find_match (n=500)",
            "value": 30.572159470413723,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=10)",
            "value": 26.592511045258554,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=50)",
            "value": 28.011887175037792,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=100)",
            "value": 27.758276788391413,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=500)",
            "value": 31.100611222934468,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=10)",
            "value": 173.67193592215557,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=50)",
            "value": 742.1193689813039,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=100)",
            "value": 1394.3130905933426,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=500)",
            "value": 6925.471015860083,
            "unit": "ns"
          },
          {
            "name": "add+remove (n=100)",
            "value": 433.32092607532144,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=10)",
            "value": 119.83533275182229,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=50)",
            "value": 128.35805926382946,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=100)",
            "value": 123.82039310603115,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=500)",
            "value": 124.12772055997921,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=10)",
            "value": 62.0147432404161,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=50)",
            "value": 60.826313883278154,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=100)",
            "value": 60.84501420949499,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=500)",
            "value": 60.74424555055933,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_10_levels",
            "value": 7205.498154905831,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_50_levels",
            "value": 70933.47902024369,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_100_levels",
            "value": 231807.77985556074,
            "unit": "ns"
          },
          {
            "name": "find_match_alloc (n=100)",
            "value": 30.981338026809745,
            "unit": "ns"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "abauer@janestreet.com",
            "name": "Aaron Bauer",
            "username": "awilliambauer"
          },
          "committer": {
            "email": "abauer@janestreet.com",
            "name": "Aaron Bauer",
            "username": "awilliambauer"
          },
          "distinct": true,
          "id": "59375b3721dd5137a36c4de3abe973b9e0ad60cc",
          "message": "ai intro, part 3 exercises, claude code files",
          "timestamp": "2026-07-01T04:21:23Z",
          "tree_id": "78d26c220c6fa48f14ba23bc009b50efe07aee98",
          "url": "https://github.com/jane-street-immersion-program/jsip-exchange-part-3-group-a/commit/59375b3721dd5137a36c4de3abe973b9e0ad60cc"
        },
        "date": 1782880010944,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "find_match (n=10)",
            "value": 26.92786237455477,
            "unit": "ns"
          },
          {
            "name": "find_match (n=50)",
            "value": 27.164110235678365,
            "unit": "ns"
          },
          {
            "name": "find_match (n=100)",
            "value": 26.152717746320327,
            "unit": "ns"
          },
          {
            "name": "find_match (n=500)",
            "value": 29.26928526046065,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=10)",
            "value": 25.53350853152688,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=50)",
            "value": 26.856740650625614,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=100)",
            "value": 26.605833623988584,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=500)",
            "value": 28.76469956381987,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=10)",
            "value": 167.29735709646476,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=50)",
            "value": 738.5907336265557,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=100)",
            "value": 1375.105287621414,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=500)",
            "value": 6787.894632370046,
            "unit": "ns"
          },
          {
            "name": "add+remove (n=100)",
            "value": 435.07818331834164,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=10)",
            "value": 116.95862968397813,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=50)",
            "value": 123.17009923447185,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=100)",
            "value": 126.4715382665791,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=500)",
            "value": 121.47035288833109,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=10)",
            "value": 60.82905095529648,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=50)",
            "value": 56.37829598042529,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=100)",
            "value": 56.284825800638856,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=500)",
            "value": 58.368268844022076,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_10_levels",
            "value": 7575.766016234786,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_50_levels",
            "value": 74156.09729245993,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_100_levels",
            "value": 228726.2753620758,
            "unit": "ns"
          },
          {
            "name": "find_match_alloc (n=100)",
            "value": 29.166089233571565,
            "unit": "ns"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "64043453+wuad391@users.noreply.github.com",
            "name": "wuad391",
            "username": "wuad391"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "6124c04765596a2701c42d338fa5543f2becc3f2",
          "message": "Merge pull request #1 from jane-street-immersion-program/hansel-spammer-bot\n\nA unified module for random functions used by bots. After this commit, group members should refactor their bot code to use this module.",
          "timestamp": "2026-07-02T12:30:52-04:00",
          "tree_id": "d43b71abea8a838e8d1677e93a969b86dfa4a5e2",
          "url": "https://github.com/jane-street-immersion-program/jsip-exchange-part-3-group-a/commit/6124c04765596a2701c42d338fa5543f2becc3f2"
        },
        "date": 1783010198488,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "find_match (n=10)",
            "value": 25.14903533660447,
            "unit": "ns"
          },
          {
            "name": "find_match (n=50)",
            "value": 26.24129215036972,
            "unit": "ns"
          },
          {
            "name": "find_match (n=100)",
            "value": 26.353691087686904,
            "unit": "ns"
          },
          {
            "name": "find_match (n=500)",
            "value": 28.556040672388498,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=10)",
            "value": 25.654493132292853,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=50)",
            "value": 26.996809889343634,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=100)",
            "value": 27.725763163132488,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=500)",
            "value": 29.684349183876492,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=10)",
            "value": 162.40388115867492,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=50)",
            "value": 682.0074375160241,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=100)",
            "value": 1334.1717442566403,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=500)",
            "value": 6608.762059149684,
            "unit": "ns"
          },
          {
            "name": "add+remove (n=100)",
            "value": 403.925657036823,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=10)",
            "value": 117.15647973855356,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=50)",
            "value": 123.50071865218185,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=100)",
            "value": 123.47854227394176,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=500)",
            "value": 124.44269147068367,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=10)",
            "value": 61.19724470163954,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=50)",
            "value": 60.105481345900586,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=100)",
            "value": 59.182101672549706,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=500)",
            "value": 59.85435938094135,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_10_levels",
            "value": 7343.460673006789,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_50_levels",
            "value": 73220.95692062435,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_100_levels",
            "value": 213118.23066847466,
            "unit": "ns"
          },
          {
            "name": "find_match_alloc (n=100)",
            "value": 29.83023354102512,
            "unit": "ns"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "64043453+wuad391@users.noreply.github.com",
            "name": "wuad391",
            "username": "wuad391"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "a15e25b0add02c40dc4de7a9baa55cb5540672eb",
          "message": "Merge pull request #4 from jane-street-immersion-program/momentum-trader\n\nAdded hansel's mm bot, noise trader, momentum trader, and spammer bot. Also made the final changes to rpc shape and added a bot tesitng harness (make recording bot).",
          "timestamp": "2026-07-06T11:44:34-04:00",
          "tree_id": "860709fb08ef36f33686f8eb1f32963167463d82",
          "url": "https://github.com/jane-street-immersion-program/jsip-exchange-part-3-group-a/commit/a15e25b0add02c40dc4de7a9baa55cb5540672eb"
        },
        "date": 1783352881395,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "find_match (n=10)",
            "value": 54.06689944634942,
            "unit": "ns"
          },
          {
            "name": "find_match (n=50)",
            "value": 56.11524307619183,
            "unit": "ns"
          },
          {
            "name": "find_match (n=100)",
            "value": 57.33440628088229,
            "unit": "ns"
          },
          {
            "name": "find_match (n=500)",
            "value": 60.525614419848935,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=10)",
            "value": 54.069871149241536,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=50)",
            "value": 53.77028164440332,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=100)",
            "value": 54.88449724669087,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=500)",
            "value": 58.4064286362279,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=10)",
            "value": 148.23873106256363,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=50)",
            "value": 622.0050942635175,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=100)",
            "value": 1208.2342796462806,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=500)",
            "value": 6007.094223099946,
            "unit": "ns"
          },
          {
            "name": "add+remove (n=100)",
            "value": 441.39699620218494,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=10)",
            "value": 127.45477407680099,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=50)",
            "value": 134.90250441632833,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=100)",
            "value": 135.24871723444656,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=500)",
            "value": 128.97452067356625,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=10)",
            "value": 62.6341628635576,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=50)",
            "value": 62.639580729087555,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=100)",
            "value": 62.64527395695948,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=500)",
            "value": 62.82206634652063,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_10_levels",
            "value": 7695.961723703492,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_50_levels",
            "value": 69873.5228832771,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_100_levels",
            "value": 228449.91884288954,
            "unit": "ns"
          },
          {
            "name": "find_match_alloc (n=100)",
            "value": 58.52700519090937,
            "unit": "ns"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "64043453+wuad391@users.noreply.github.com",
            "name": "wuad391",
            "username": "wuad391"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "478e03dd000e6340f3f4d6daf459be54ef408d2b",
          "message": "Merge pull request #7 from jane-street-immersion-program/lijia/slow_consumer\n\nLijia added slow consumer bot, Sadat reviewed.",
          "timestamp": "2026-07-06T13:54:02-04:00",
          "tree_id": "00d9a37a6980978bc7909bbc38e0256e825db049",
          "url": "https://github.com/jane-street-immersion-program/jsip-exchange-part-3-group-a/commit/478e03dd000e6340f3f4d6daf459be54ef408d2b"
        },
        "date": 1783360720851,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "find_match (n=10)",
            "value": 46.40304747473737,
            "unit": "ns"
          },
          {
            "name": "find_match (n=50)",
            "value": 48.48215853453798,
            "unit": "ns"
          },
          {
            "name": "find_match (n=100)",
            "value": 49.99522311323508,
            "unit": "ns"
          },
          {
            "name": "find_match (n=500)",
            "value": 54.14288609679625,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=10)",
            "value": 46.51529947549766,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=50)",
            "value": 48.30972192316259,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=100)",
            "value": 50.33766312726646,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=500)",
            "value": 54.919901906209816,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=10)",
            "value": 140.45847620215986,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=50)",
            "value": 590.4183453173865,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=100)",
            "value": 1144.94091094238,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=500)",
            "value": 5614.081787766312,
            "unit": "ns"
          },
          {
            "name": "add+remove (n=100)",
            "value": 363.6796244929074,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=10)",
            "value": 113.57820389028382,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=50)",
            "value": 120.9101525673174,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=100)",
            "value": 116.3014135236565,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=500)",
            "value": 120.25224812707359,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=10)",
            "value": 59.520725008563495,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=50)",
            "value": 59.4184859332064,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=100)",
            "value": 59.41730736087282,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=500)",
            "value": 59.40090613020159,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_10_levels",
            "value": 7328.2742239894005,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_50_levels",
            "value": 67823.54534450614,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_100_levels",
            "value": 199621.05361650942,
            "unit": "ns"
          },
          {
            "name": "find_match_alloc (n=100)",
            "value": 51.235993701631834,
            "unit": "ns"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "64043453+wuad391@users.noreply.github.com",
            "name": "wuad391",
            "username": "wuad391"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "77d19d90912189cc18a5accf45b63bfd3ed9ada5",
          "message": "Merge pull request #6 from jane-street-immersion-program/sadat-filler_bot\n\nSadat filler bot",
          "timestamp": "2026-07-06T14:13:52-04:00",
          "tree_id": "3f9839dd7e68179a77229e3cfaa97e9a1d844ed0",
          "url": "https://github.com/jane-street-immersion-program/jsip-exchange-part-3-group-a/commit/77d19d90912189cc18a5accf45b63bfd3ed9ada5"
        },
        "date": 1783361864768,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "find_match (n=10)",
            "value": 47.41636549860951,
            "unit": "ns"
          },
          {
            "name": "find_match (n=50)",
            "value": 49.52803437734682,
            "unit": "ns"
          },
          {
            "name": "find_match (n=100)",
            "value": 50.75063489855484,
            "unit": "ns"
          },
          {
            "name": "find_match (n=500)",
            "value": 55.192095753390184,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=10)",
            "value": 47.66978816679114,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=50)",
            "value": 49.0922464052377,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=100)",
            "value": 50.697770558131495,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=500)",
            "value": 55.34627035873849,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=10)",
            "value": 144.82622176357535,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=50)",
            "value": 609.1811471743998,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=100)",
            "value": 1157.7814182096315,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=500)",
            "value": 5711.635983106353,
            "unit": "ns"
          },
          {
            "name": "add+remove (n=100)",
            "value": 381.82271168360717,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=10)",
            "value": 111.07785749866322,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=50)",
            "value": 117.58229211276715,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=100)",
            "value": 118.27302836062009,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=500)",
            "value": 118.20196903887498,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=10)",
            "value": 59.013479887139155,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=50)",
            "value": 58.903122183382195,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=100)",
            "value": 58.00178159266791,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=500)",
            "value": 57.87948502680126,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_10_levels",
            "value": 7506.491557049012,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_50_levels",
            "value": 69089.0722583342,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_100_levels",
            "value": 201808.38736788827,
            "unit": "ns"
          },
          {
            "name": "find_match_alloc (n=100)",
            "value": 50.658371797778926,
            "unit": "ns"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "64043453+wuad391@users.noreply.github.com",
            "name": "wuad391",
            "username": "wuad391"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "b519e04195cbde6170c5bbb600da355b1b867170",
          "message": "Merge pull request #8 from jane-street-immersion-program/pump_and_dump_bot\n\nAdd pump-and-dump behavior to the spammer",
          "timestamp": "2026-07-06T14:36:49-04:00",
          "tree_id": "02cb4e96b2e6c86edb40e7b6c7e266ad1d00c25b",
          "url": "https://github.com/jane-street-immersion-program/jsip-exchange-part-3-group-a/commit/b519e04195cbde6170c5bbb600da355b1b867170"
        },
        "date": 1783363291757,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "find_match (n=10)",
            "value": 49.61397587802836,
            "unit": "ns"
          },
          {
            "name": "find_match (n=50)",
            "value": 51.97031067509585,
            "unit": "ns"
          },
          {
            "name": "find_match (n=100)",
            "value": 54.17980033442493,
            "unit": "ns"
          },
          {
            "name": "find_match (n=500)",
            "value": 57.460500581266864,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=10)",
            "value": 49.56691497289834,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=50)",
            "value": 51.87788212153916,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=100)",
            "value": 54.229675173606786,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=500)",
            "value": 58.33622440130732,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=10)",
            "value": 137.23592509207973,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=50)",
            "value": 577.4921693725586,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=100)",
            "value": 1142.9533358564745,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=500)",
            "value": 5625.69288012236,
            "unit": "ns"
          },
          {
            "name": "add+remove (n=100)",
            "value": 355.9559485450896,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=10)",
            "value": 111.83421880868825,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=50)",
            "value": 119.41843262211201,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=100)",
            "value": 120.31204322511151,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=500)",
            "value": 117.13220312402088,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=10)",
            "value": 58.488213074879425,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=50)",
            "value": 57.62196495584862,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=100)",
            "value": 58.589094092894044,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=500)",
            "value": 57.33372232446547,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_10_levels",
            "value": 7262.163274190246,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_50_levels",
            "value": 69442.86618243944,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_100_levels",
            "value": 204548.2313426863,
            "unit": "ns"
          },
          {
            "name": "find_match_alloc (n=100)",
            "value": 55.33857942351599,
            "unit": "ns"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "64275957+Hanny283@users.noreply.github.com",
            "name": "Hansel Carmona",
            "username": "Hanny283"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "a3225d5c941616a33e61b7ab7b9661198fe684c3",
          "message": "Merge pull request #2 from jane-street-immersion-program/robyn/cancel-storm\n\nMM bots, Noise trader,  Cancel Storm bots. Other scenarios implemented as well. (Robyn)",
          "timestamp": "2026-07-06T15:08:05-04:00",
          "tree_id": "e25e21d30815d55a7e6e754f50970af6402ca8a4",
          "url": "https://github.com/jane-street-immersion-program/jsip-exchange-part-3-group-a/commit/a3225d5c941616a33e61b7ab7b9661198fe684c3"
        },
        "date": 1783365114738,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "find_match (n=10)",
            "value": 51.36763384973465,
            "unit": "ns"
          },
          {
            "name": "find_match (n=50)",
            "value": 52.80576473969439,
            "unit": "ns"
          },
          {
            "name": "find_match (n=100)",
            "value": 54.18397150208174,
            "unit": "ns"
          },
          {
            "name": "find_match (n=500)",
            "value": 56.9054305012319,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=10)",
            "value": 50.74980797745853,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=50)",
            "value": 52.43681945962113,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=100)",
            "value": 54.185446108088335,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=500)",
            "value": 57.367824305388304,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=10)",
            "value": 156.50792993913223,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=50)",
            "value": 666.5849352037557,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=100)",
            "value": 1412.865897188143,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=500)",
            "value": 7069.722494912715,
            "unit": "ns"
          },
          {
            "name": "add+remove (n=100)",
            "value": 407.0909168486829,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=10)",
            "value": 126.43096462279551,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=50)",
            "value": 126.28317895714873,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=100)",
            "value": 127.52701121709752,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=500)",
            "value": 118.79156705750721,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=10)",
            "value": 59.621378859816936,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=50)",
            "value": 59.64605322988839,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=100)",
            "value": 59.68969764360335,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=500)",
            "value": 57.02497034702877,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_10_levels",
            "value": 7682.07465694306,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_50_levels",
            "value": 68058.372268346,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_100_levels",
            "value": 202306.20865188027,
            "unit": "ns"
          },
          {
            "name": "find_match_alloc (n=100)",
            "value": 56.89218023264062,
            "unit": "ns"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "64275957+Hanny283@users.noreply.github.com",
            "name": "Hansel Carmona",
            "username": "Hanny283"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "587b5ddfce7d90405ab4c7dfa88506b0c863f245",
          "message": "Merge pull request #9 from jane-street-immersion-program/robyn/bot-documentation\n\nadded bot documentation",
          "timestamp": "2026-07-07T09:55:15-04:00",
          "tree_id": "beb71e695338ecb28d060e058112c49672804cd9",
          "url": "https://github.com/jane-street-immersion-program/jsip-exchange-part-3-group-a/commit/587b5ddfce7d90405ab4c7dfa88506b0c863f245"
        },
        "date": 1783432744546,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "find_match (n=10)",
            "value": 48.3108532168259,
            "unit": "ns"
          },
          {
            "name": "find_match (n=50)",
            "value": 48.465430481752364,
            "unit": "ns"
          },
          {
            "name": "find_match (n=100)",
            "value": 49.6990745986139,
            "unit": "ns"
          },
          {
            "name": "find_match (n=500)",
            "value": 53.81725167830055,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=10)",
            "value": 46.319515562446504,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=50)",
            "value": 48.30916823110844,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=100)",
            "value": 49.718343653340206,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=500)",
            "value": 54.29414088765455,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=10)",
            "value": 137.19933880529737,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=50)",
            "value": 577.0455919474903,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=100)",
            "value": 1140.1742707278509,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=500)",
            "value": 5590.739373790816,
            "unit": "ns"
          },
          {
            "name": "add+remove (n=100)",
            "value": 383.31133597110704,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=10)",
            "value": 114.81778738019051,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=50)",
            "value": 121.83616764520967,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=100)",
            "value": 121.26632289814934,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=500)",
            "value": 119.53937224384316,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=10)",
            "value": 59.478003003100966,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=50)",
            "value": 58.662789735212264,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=100)",
            "value": 59.646376902442185,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=500)",
            "value": 59.59757781157073,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_10_levels",
            "value": 7452.543887506143,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_50_levels",
            "value": 69209.98829820311,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_100_levels",
            "value": 217637.26998688298,
            "unit": "ns"
          },
          {
            "name": "find_match_alloc (n=100)",
            "value": 49.746566428969174,
            "unit": "ns"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "64275957+Hanny283@users.noreply.github.com",
            "name": "Hansel Carmona",
            "username": "Hanny283"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "48cd23c8edbd04b74e8019d3b2a3538c557e1150",
          "message": "Merge pull request #10 from jane-street-immersion-program/lijia/quote-stuffer\n\nLijia/quote stuffer",
          "timestamp": "2026-07-07T10:00:54-04:00",
          "tree_id": "332e55e4592c7b82d6ddda08b4635c723925debd",
          "url": "https://github.com/jane-street-immersion-program/jsip-exchange-part-3-group-a/commit/48cd23c8edbd04b74e8019d3b2a3538c557e1150"
        },
        "date": 1783433149686,
        "tool": "customSmallerIsBetter",
        "benches": [
          {
            "name": "find_match (n=10)",
            "value": 36.5252017745966,
            "unit": "ns"
          },
          {
            "name": "find_match (n=50)",
            "value": 39.96702736081538,
            "unit": "ns"
          },
          {
            "name": "find_match (n=100)",
            "value": 42.72460766391902,
            "unit": "ns"
          },
          {
            "name": "find_match (n=500)",
            "value": 48.355902972518926,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=10)",
            "value": 36.63840689009267,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=50)",
            "value": 40.01745109390068,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=100)",
            "value": 41.91277287600257,
            "unit": "ns"
          },
          {
            "name": "find_match_miss (n=500)",
            "value": 48.68914288259511,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=10)",
            "value": 126.08701528155589,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=50)",
            "value": 571.8907214202316,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=100)",
            "value": 1100.8966378040209,
            "unit": "ns"
          },
          {
            "name": "best_bid_offer (n=500)",
            "value": 5589.573464241015,
            "unit": "ns"
          },
          {
            "name": "add+remove (n=100)",
            "value": 296.827420573229,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=10)",
            "value": 91.83074255808032,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=50)",
            "value": 97.22099033958084,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=100)",
            "value": 97.2489951915448,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_cross (n=500)",
            "value": 97.08805026179863,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=10)",
            "value": 47.771307094693725,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=50)",
            "value": 46.55087005986347,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=100)",
            "value": 46.482433741367664,
            "unit": "ns"
          },
          {
            "name": "submit_ioc_miss (n=500)",
            "value": 46.57300525041551,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_10_levels",
            "value": 6147.895787717581,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_50_levels",
            "value": 56601.67978053641,
            "unit": "ns"
          },
          {
            "name": "submit_sweep_100_levels",
            "value": 173936.0207523388,
            "unit": "ns"
          },
          {
            "name": "find_match_alloc (n=100)",
            "value": 42.39712358566356,
            "unit": "ns"
          }
        ]
      }
    ]
  }
}
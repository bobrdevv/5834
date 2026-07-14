import 'package:flutter/material.dart';
import '../app_core/app_constants/app_assets.dart';

class RarityData {
  const RarityData({
    required this.id, required this.label, required this.weight,
    required this.order, required this.color,
  });
  final String id, label;
  final double weight;
  final int order;
  final Color color;
}

const kRarities = <String, RarityData>{
  'common':    RarityData(id:'common',    label:'Common',    weight:58.0, order:0, color:Color.fromRGBO(143,166,189,1)),
  'rare':      RarityData(id:'rare',      label:'Rare',      weight:26.0, order:1, color:Color.fromRGBO(58, 166,255,1)),
  'epic':      RarityData(id:'epic',      label:'Epic',      weight:11.0, order:2, color:Color.fromRGBO(176,107,255,1)),
  'legendary': RarityData(id:'legendary', label:'Legendary', weight:4.2,  order:3, color:Color.fromRGBO(255,176,46, 1)),
  'mythic':    RarityData(id:'mythic',    label:'Mythic',    weight:0.8,  order:4, color:Color.fromRGBO(255,77, 141,1)),
};

class ItemModel {
  const ItemModel({
    required this.id, required this.name, required this.cat,
    required this.rarity, required this.img, required this.pearls,
    required this.desc, this.isFrag = false,
  });
  final String id, name, cat, rarity, img, desc;
  final int pearls;
  final bool isFrag;
}

const kItems = <String, ItemModel>{
  'clownfish': ItemModel(id:'clownfish', name:'Clownfish',         cat:'creature', rarity:'common',    img:AppAssets.clownfish,   pearls:8,   desc:'A cheerful reef dweller darting between anemone fronds.'),
  'blue_tang': ItemModel(id:'blue_tang', name:'Regal Tang',        cat:'creature', rarity:'common',    img:AppAssets.blueTang,    pearls:9,   desc:'Electric-blue grazer of the shallow coral gardens.'),
  'moorish':   ItemModel(id:'moorish',   name:'Moorish Idol',      cat:'creature', rarity:'rare',      img:AppAssets.moorishIdol, pearls:22,  desc:'Elegant banded swimmer, prized by collectors.'),
  'angelfish': ItemModel(id:'angelfish', name:'Emperor Angelfish', cat:'creature', rarity:'rare',      img:AppAssets.angelfish,   pearls:24,  desc:'Wears royal stripes across the reef wall.'),
  'turtle':    ItemModel(id:'turtle',    name:'Sea Turtle',        cat:'creature', rarity:'rare',      img:AppAssets.seaTurtle,   pearls:30,  desc:'Ancient mariner, older than the wrecks below.'),
  'dolphin':   ItemModel(id:'dolphin',   name:'Reef Dolphin',      cat:'creature', rarity:'epic',      img:AppAssets.dolphin,     pearls:55,  desc:'Curious and quick, escorts divers through the blue.'),
  'jelly':     ItemModel(id:'jelly',     name:'Moon Jelly',        cat:'creature', rarity:'epic',      img:AppAssets.jellyfish,   pearls:60,  desc:'A drifting lantern pulsing in the midnight zone.'),
  'manta':     ItemModel(id:'manta',     name:'Manta Ray',         cat:'creature', rarity:'epic',      img:AppAssets.mantaRay,    pearls:70,  desc:'A silent shadow gliding on five-metre wings.'),
  'octopus':   ItemModel(id:'octopus',   name:'Crimson Octopus',   cat:'creature', rarity:'rare',      img:AppAssets.octopus,     pearls:34,  desc:'Eight-armed escape artist of the wreck holds.'),
  'shark':     ItemModel(id:'shark',     name:'Great Shark',       cat:'creature', rarity:'epic',      img:AppAssets.shark,       pearls:85,  desc:'Apex patroller of the open trench.'),
  'squid':     ItemModel(id:'squid',     name:'Giant Squid',       cat:'creature', rarity:'legendary', img:AppAssets.squid,       pearls:180, desc:'Rarely seen, it haunts the lightless deep.'),
  'kraken':    ItemModel(id:'kraken',    name:'The Kraken',        cat:'creature', rarity:'mythic',    img:AppAssets.kraken,      pearls:600, desc:'Legend says the trench itself is its lair.'),

  'bottle':   ItemModel(id:'bottle',   name:'Message in a Bottle', cat:'treasure', rarity:'common',    img:AppAssets.bottle,        pearls:6,   desc:'Sealed wax, a faded note still legible inside.'),
  'shell':    ItemModel(id:'shell',    name:'Scallop Shell',        cat:'treasure', rarity:'common',    img:AppAssets.shell,         pearls:5,   desc:'A perfect fan, ridged and sun-bleached.'),
  'coral':    ItemModel(id:'coral',    name:'Living Coral',         cat:'treasure', rarity:'common',    img:AppAssets.coral,         pearls:7,   desc:'A vivid colony fragment, still growing.'),
  'anchor':   ItemModel(id:'anchor',   name:'Rusted Anchor',        cat:'treasure', rarity:'common',    img:AppAssets.anchor,        pearls:12,  desc:'Iron fluke claimed by barnacles and time.'),
  'porthole': ItemModel(id:'porthole', name:'Corroded Porthole',    cat:'treasure', rarity:'common',    img:AppAssets.rustyPorthole, pearls:10,  desc:"A ship's eye, glass long gone to the sea."),
  'bronze':   ItemModel(id:'bronze',   name:'Bronze Doubloon',      cat:'treasure', rarity:'rare',      img:AppAssets.bronzeCoin,    pearls:26,  desc:"Stamped with a forgotten captain's mark."),
  'silver':   ItemModel(id:'silver',   name:'Silver Coin',          cat:'treasure', rarity:'rare',      img:AppAssets.silverCoin,    pearls:40,  desc:'Tarnished, but the milling is still sharp.'),
  'gold':     ItemModel(id:'gold',     name:'Gold Sovereign',       cat:'treasure', rarity:'epic',      img:AppAssets.goldCoin,      pearls:90,  desc:'Pure gold, untouched by the salt.'),
  'pearl':    ItemModel(id:'pearl',    name:'Black Pearl Oyster',   cat:'treasure', rarity:'epic',      img:AppAssets.pearlOyster,   pearls:110, desc:'A flawless pearl nested in mother-of-pearl.'),
  'gem':      ItemModel(id:'gem',      name:'Abyssal Gem',          cat:'treasure', rarity:'legendary', img:AppAssets.gem,           pearls:220, desc:'A crystal that holds its own cold light.'),
  'chest':    ItemModel(id:'chest',    name:'Treasure Chest',       cat:'treasure', rarity:'legendary', img:AppAssets.chest,         pearls:260, desc:'Banded oak, the lock sprung centuries ago.'),

  'compass':  ItemModel(id:'compass',  name:"Mariner's Compass",  cat:'artifact', rarity:'rare',      img:AppAssets.compass,      pearls:38,  desc:'Brass needle still true to magnetic north.'),
  'spyglass': ItemModel(id:'spyglass', name:"Captain's Spyglass", cat:'artifact', rarity:'rare',      img:AppAssets.spyglass,     pearls:42,  desc:'Three-draw brass, the lens miraculously intact.'),
  'scroll':   ItemModel(id:'scroll',   name:'Ancient Scroll',     cat:'artifact', rarity:'epic',      img:AppAssets.scroll,       pearls:95,  desc:'Vellum sealed against the deep — lore within.'),
  'mapfrag':  ItemModel(id:'mapfrag',  name:'Map Fragment',       cat:'artifact', rarity:'epic',      img:AppAssets.treasureMap,  pearls:0,   desc:'A torn piece of a greater chart. Collect them all.', isFrag:true),

  'crown':   ItemModel(id:'crown',   name:'Sunken Crown',        cat:'relic', rarity:'legendary', img:AppAssets.crown,       pearls:340, desc:'Gold and gemstones of a drowned kingdom.'),
  'skull':   ItemModel(id:'skull',   name:'Cursed Skull',        cat:'relic', rarity:'legendary', img:AppAssets.goldenSkull, pearls:380, desc:'Solid gold, its garnet eyes seem to watch you.'),
  'trident': ItemModel(id:'trident', name:'Trident of the Deep', cat:'relic', rarity:'mythic',    img:AppAssets.trident,     pearls:900, desc:'The fabled spear of the abyss sovereign.'),
};

class ZoneModel {
  const ZoneModel({
    required this.id, required this.name, required this.tier,
    required this.depth, required this.dmin, required this.dmax,
    required this.img, required this.tint, required this.sub,
    required this.unlock, required this.pool,
  });
  final String id, name, depth, img, tint, sub, unlock;
  final int tier, dmin, dmax;
  final List<String> pool;
}

const kZones = <String, ZoneModel>{
  'reef':      ZoneModel(id:'reef',      name:'Coral Reef',     tier:1, depth:'0–120 m',    dmin:20,   dmax:120,   img:AppAssets.zoneReef,      tint:'#1F9A8E', sub:'Sunlit gardens teeming with life.',              unlock:'start',           pool:['clownfish','blue_tang','moorish','angelfish','turtle','dolphin','shell','coral','bottle','pearl']),
  'graveyard': ZoneModel(id:'graveyard', name:'Ship Graveyard', tier:2, depth:'120–400 m',  dmin:120,  dmax:400,   img:AppAssets.zoneGraveyard, tint:'#5B7184', sub:'Hulls rest where the current dropped them.',    unlock:'items 7',         pool:['anchor','porthole','bronze','silver','bottle','shell','octopus','compass','spyglass','chest']),
  'pirate':    ZoneModel(id:'pirate',    name:'Pirate Bay',     tier:3, depth:'400–900 m',  dmin:400,  dmax:900,   img:AppAssets.zonePirate,    tint:'#C98A3A', sub:'Plunder lost on a moonless raid.',               unlock:'upgrade hull 3',  pool:['gold','silver','bronze','chest','crown','skull','mapfrag','scroll','spyglass','gem']),
  'bermuda':   ZoneModel(id:'bermuda',   name:'Bermuda Sector', tier:4, depth:'0.9–2.5 km', dmin:900,  dmax:2500,  img:AppAssets.zoneBermuda,   tint:'#7B6FD6', sub:'Instruments spin. Something is wrong here.',    unlock:'pirate_frag 1', pool:['jelly','manta','gem','scroll','mapfrag','compass','squid','shark']),
  'mariana':   ZoneModel(id:'mariana',   name:'Mariana Trench', tier:5, depth:'2.5–11 km',  dmin:2500, dmax:11000, img:AppAssets.zoneMariana,   tint:'#2BB3C9', sub:'The endgame. Crushing dark and ancient things.', unlock:'bermuda_frag 1',          pool:['kraken','trident','skull','crown','gem','shark','squid','jelly']),
};

double _catalogPow(double base, int exp) {
  double result = 1.0;
  for (int i = 0; i < exp; i++) {
    result *= base;
  }
  return result;
}

class UpgradeModel {
  const UpgradeModel({
    required this.key, required this.name, required this.img,
    required this.metric, required this.desc,
    required this.base, required this.growth,
  });
  final String key, name, img, metric, desc;
  final double base, growth;

  int costAt(int nextLevel) => (base * _catalogPow(growth, nextLevel - 1)).round();
}

const kUpgrades = <String, UpgradeModel>{
  'hull':    UpgradeModel(key:'hull',    name:'Submarine Hull',  img:AppAssets.hull,    metric:'Max depth',      desc:'Reinforce the pressure hull to reach deeper zones.',  base:120, growth:1.55),
  'sonar':   UpgradeModel(key:'sonar',   name:'Sonar Array',     img:AppAssets.sonar,   metric:'Rare loot boost', desc:'Tune the sonar to surface rarer discoveries.',         base:150, growth:1.60),
  'oxygen':  UpgradeModel(key:'oxygen',  name:'Oxygen Tank',     img:AppAssets.oxygen,  metric:'Dive range',      desc:'Extend life-support for longer expeditions.',          base:140, growth:1.55),
  'scanner': UpgradeModel(key:'scanner', name:'Anomaly Scanner', img:AppAssets.scanner, metric:'Event chance',    desc:'Detect hidden signals and trigger rare events.',        base:170, growth:1.62),
  'cargo':   UpgradeModel(key:'cargo',   name:'Cargo Bay',       img:AppAssets.cargo,   metric:'Loot per dive',   desc:'More racks means more haul carried home.',             base:130, growth:1.50),
};

const kSubMarkNames = <String>[
  'Mk.I Scout', 'Mk.II Diver', 'Mk.III Explorer',
  'Mk.IV Surveyor', 'Mk.V Cartographer', 'Mk.VI Leviathan',
];

class EventModel {
  const EventModel({
    required this.id, required this.name, required this.img,
    required this.tint, required this.rewardOrder, required this.minTier,
    required this.desc,
  });
  final String id, name, img, tint, desc;
  final int rewardOrder, minTier;
}

const kEvents = <String, EventModel>{
  'signal':    EventModel(id:'signal',    name:'Unknown Signal',    img:AppAssets.eventSignal,     tint:'#38E1FF', rewardOrder:1, minTier:1, desc:'A rhythmic ping from the dark. The sonar locks on…'),
  'wreck':     EventModel(id:'wreck',     name:'Sunken Ship Found', img:AppAssets.pirateShipwreck, tint:'#C98A3A', rewardOrder:2, minTier:1, desc:'A pirate hull looms from the gloom, holds still sealed.'),
  'ghostsub':  EventModel(id:'ghostsub',  name:'Ghost Submarine',   img:AppAssets.ghostSub,        tint:'#2AFF8A', rewardOrder:1, minTier:1, desc:'A derelict sub drifts past, lights flickering.'),
  'ruins':     EventModel(id:'ruins',     name:'Ancient Ruins',     img:AppAssets.ruins,           tint:'#FFD15C', rewardOrder:3, minTier:3, desc:'Carved stone columns rise from the trench floor.'),
  'leviathan': EventModel(id:'leviathan', name:'Leviathan Shadow',  img:AppAssets.kraken,          tint:'#FF4D8D', rewardOrder:4, minTier:4, desc:'Something vast moves below. The hull groans.'),
};

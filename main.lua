SMODS.Font {
    key = 'emojifont',
    path = 'emojifont.ttf',
    render_scale = 200,
    TEXT_HEIGHT_SCALE = 0.83,
    TEXT_OFFSET = { x = 10, y = -20 },
    FONTSCALE = 0.1,
    squish = 1,
    DESCSCALE = 1
}

SMODS.Atlas({
    key = "modicon", 
    path = "ModIcon.png", 
    px = 34,
    py = 34,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "TierZero", 
    path = "TierZero.png", 
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "Quattro", 
    path = "Quattro.png", 
    px = 71,
    py = 95,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "balatro", 
    path = "balatro.png", 
    px = 333,
    py = 216,
    prefix_config = { key = false },
    atlas_table = "ASSET_ATLAS"
})


SMODS.Atlas({
    key = "CustomJokers", 
    path = "CustomJokers.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "CustomConsumables", 
    path = "CustomConsumables.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "Masterline", 
    path = "Masterline.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "Immortal", 
    path = "Immortal.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "Ultimate", 
    path = "Ultimate.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "CustomBoosters", 
    path = "CustomBoosters.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "CustomEnhancements", 
    path = "CustomEnhancements.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "CustomSeals", 
    path = "CustomSeals.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
}):register()

SMODS.Atlas({
    key = "CustomVouchers", 
    path = "CustomVouchers.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "CustomDecks", 
    path = "CustomDecks.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

local NFS = require("nativefs")
to_big = to_big or function(a) return a end
lenient_bignum = lenient_bignum or function(a) return a end
-- this function is used to load everything within a folder.-- Jokerforge doesnt use it because it doesnt make loading order easy
local function load_folder(path)
    local files = NFS.getDirectoryItemsInfo(mod_path .. "/" .. path)
    for i = 1, #files do
        local file_name = files[i].name
        if file_name:sub(-4) == ".lua" then
            assert(SMODS.load_file(path .. file_name))()
        end
    end
end
-- load the jokers
if true then
    assert(SMODS.load_file("jokers/droolingfih.lua"))()
    assert(SMODS.load_file("jokers/noears.lua"))()
    assert(SMODS.load_file("jokers/juicyyams.lua"))()
    assert(SMODS.load_file("jokers/creepypasta.lua"))()
    assert(SMODS.load_file("jokers/flimsyrod.lua"))()
    assert(SMODS.load_file("jokers/dormantwillpower.lua"))()
    assert(SMODS.load_file("jokers/nicenature.lua"))()
    assert(SMODS.load_file("jokers/_9hourkritaruntime.lua"))()
    assert(SMODS.load_file("jokers/fivefive.lua"))()
    assert(SMODS.load_file("jokers/onetrickpony.lua"))()
    assert(SMODS.load_file("jokers/manifestation.lua"))()
    assert(SMODS.load_file("jokers/mycatd.lua"))()
    assert(SMODS.load_file("jokers/luzny.lua"))()
    assert(SMODS.load_file("jokers/joebartass.lua"))()
    assert(SMODS.load_file("jokers/dubiousverdict.lua"))()
    assert(SMODS.load_file("jokers/swirlingelegancy.lua"))()
    assert(SMODS.load_file("jokers/spectregargantua.lua"))()
    assert(SMODS.load_file("jokers/stupidassshroom.lua"))()
    assert(SMODS.load_file("jokers/willie.lua"))()
    assert(SMODS.load_file("jokers/sacrificialentropy.lua"))()
    assert(SMODS.load_file("jokers/astonmachan.lua"))()
    assert(SMODS.load_file("jokers/chatgeepeetee.lua"))()
    assert(SMODS.load_file("jokers/caparezza.lua"))()
    assert(SMODS.load_file("jokers/crossroads.lua"))()
    assert(SMODS.load_file("jokers/phobos92.lua"))()
    assert(SMODS.load_file("jokers/simsimsimsahur.lua"))()
    assert(SMODS.load_file("jokers/stupidasspowercard.lua"))()
    assert(SMODS.load_file("jokers/isshinashina.lua"))()
    assert(SMODS.load_file("jokers/somethingmayhappen.lua"))()
    assert(SMODS.load_file("jokers/lord.lua"))()
    assert(SMODS.load_file("jokers/lollipop.lua"))()
    assert(SMODS.load_file("jokers/propellerhat.lua"))()
    assert(SMODS.load_file("jokers/nickeh30.lua"))()
    assert(SMODS.load_file("jokers/heyjimmygivemeajokerwithnothin.lua"))()
    assert(SMODS.load_file("jokers/greenusopp.lua"))()
    assert(SMODS.load_file("jokers/princessjane.lua"))()
    assert(SMODS.load_file("jokers/shardbow.lua"))()
    assert(SMODS.load_file("jokers/vines.lua"))()
    assert(SMODS.load_file("jokers/whaaaaaaaat.lua"))()
    assert(SMODS.load_file("jokers/thejokerwhodoesntlikeanything.lua"))()
    assert(SMODS.load_file("jokers/karateman.lua"))()
    assert(SMODS.load_file("jokers/whoremembers.lua"))()
    assert(SMODS.load_file("jokers/samtheusbartholomuelslimqauriosenivesquire.lua"))()
    assert(SMODS.load_file("jokers/simmity.lua"))()
    assert(SMODS.load_file("jokers/drooler.lua"))()
    assert(SMODS.load_file("jokers/goldlock.lua"))()
    assert(SMODS.load_file("jokers/tinlingus.lua"))()
    assert(SMODS.load_file("jokers/mcchicken.lua"))()
    assert(SMODS.load_file("jokers/glassmedallion.lua"))()
    assert(SMODS.load_file("jokers/mimoumai.lua"))()
    assert(SMODS.load_file("jokers/whiteball.lua"))()
    assert(SMODS.load_file("jokers/markbalance.lua"))()
    assert(SMODS.load_file("jokers/marksunder.lua"))()
    assert(SMODS.load_file("jokers/marklament.lua"))()
    assert(SMODS.load_file("jokers/markdread.lua"))()
    assert(SMODS.load_file("jokers/simoxbanana.lua"))()
    assert(SMODS.load_file("jokers/awakenedwillpower.lua"))()
    assert(SMODS.load_file("jokers/immortalsimoxbanana.lua"))()
    assert(SMODS.load_file("jokers/ultimateisshin.lua"))()
    assert(SMODS.load_file("jokers/masterlinerod.lua"))()
    assert(SMODS.load_file("jokers/tier0slime.lua"))()
    assert(SMODS.load_file("jokers/truestformofself.lua"))()
end
-- load the consumables
if true then
    assert(SMODS.load_file("consumables/drool.lua"))()
    assert(SMODS.load_file("consumables/soulforge.lua"))()
    assert(SMODS.load_file("consumables/greatskeletonhand.lua"))()
    assert(SMODS.load_file("consumables/thecoordinatesmind.lua"))()
    assert(SMODS.load_file("consumables/flameofscars.lua"))()
    assert(SMODS.load_file("consumables/crowndiamond.lua"))()
end
--load the sets
assert(SMODS.load_file("consumables/sets.lua"))()
-- load the enhancements
if true then
    assert(SMODS.load_file("enhancements/ascended.lua"))()
    assert(SMODS.load_file("enhancements/drooled.lua"))()
end

-- load the seals
if true then
    assert(SMODS.load_file("seals/skeletonblessing.lua"))()
    assert(SMODS.load_file("seals/mindblessing.lua"))()
    assert(SMODS.load_file("seals/flameblessing.lua"))()
    assert(SMODS.load_file("seals/diamondblessing.lua"))()
end

-- load the vouchers
if true then
    assert(SMODS.load_file("vouchers/lacerated_vision.lua"))()
    assert(SMODS.load_file("vouchers/complete_vision.lua"))()
end

-- load the decks
if true then
    assert(SMODS.load_file("decks/my_honor_drawn_to_a_new_world.lua"))()
    assert(SMODS.load_file("decks/my_glory_spun_in_ruins.lua"))()
    assert(SMODS.load_file("decks/my_pride_bound_to_a_vow.lua"))()
    assert(SMODS.load_file("decks/my_mind_woven_in_oblivion.lua"))()
end



assert(SMODS.load_file("rarities.lua"))()


-- load boosters
assert(SMODS.load_file("boosters.lua"))()
--load sounds
assert(SMODS.load_file("sounds.lua"))()
SMODS.ObjectType({
    key = "sim_food",
    cards = {
        ["j_gros_michel"] = true,
        ["j_egg"] = true,
        ["j_ice_cream"] = true,
        ["j_cavendish"] = true,
        ["j_turtle_bean"] = true,
        ["j_diet_cola"] = true,
        ["j_popcorn"] = true,
        ["j_ramen"] = true,
        ["j_selzer"] = true
    },
})

SMODS.ObjectType({
    key = "sim_sim_jokers",
    cards = {
        ["j_sim_droolingfih"] = true,
        ["j_sim_noears"] = true,
        ["j_sim_juicyyams"] = true,
        ["j_sim_creepypasta"] = true,
        ["j_sim_flimsyrod"] = true,
        ["j_sim_dormantwillpower"] = true,
        ["j_sim_nicenature"] = true,
        ["j_sim__9hourkritaruntime"] = true,
        ["j_sim_fivefive"] = true,
        ["j_sim_onetrickpony"] = true,
        ["j_sim_manifestation"] = true,
        ["j_sim_mycatd"] = true,
        ["j_sim_luzny"] = true,
        ["j_sim_joebartass"] = true,
        ["j_sim_dubiousverdict"] = true,
        ["j_sim_swirlingelegancy"] = true,
        ["j_sim_spectregargantua"] = true,
        ["j_sim_stupidassshroom"] = true,
        ["j_sim_willie"] = true,
        ["j_sim_sacrificialentropy"] = true,
        ["j_sim_astonmachan"] = true,
        ["j_sim_chatgeepeetee"] = true,
        ["j_sim_caparezza"] = true,
        ["j_sim_crossroads"] = true,
        ["j_sim_phobos92"] = true,
        ["j_sim_isshinashina"] = true,
        ["j_sim_somethingmayhappen"] = true,
        ["j_sim_lord"] = true,
        ["j_sim_lollipop"] = true,
        ["j_sim_propellerhat"] = true,
        ["j_sim_nickeh30"] = true,
        ["j_sim_heyjimmygivemeajokerwithnothin"] = true,
        ["j_sim_greenusopp"] = true,
        ["j_sim_princessjane"] = true,
        ["j_sim_shardbow"] = true,
        ["j_sim_vines"] = true,
        ["j_sim_whaaaaaaaat"] = true,
        ["j_sim_thejokerwhodoesntlikeanything"] = true,
        ["j_sim_karateman"] = true,
        ["j_sim_whoremembers"] = true,
        ["j_sim_samtheusbartholomuelslimqauriosenivesquire"] = true,
        ["j_sim_simmity"] = true,
        ["j_sim_drooler"] = true,
        ["j_sim_goldlock"] = true,
        ["j_sim_tinlingus"] = true,
        ["j_sim_mcchicken"] = true,
        ["j_sim_glassmedallion"] = true,
        ["j_sim_mimoumai"] = true,
        ["j_sim_whiteball"] = true,
        ["j_sim_markbalance"] = true,
        ["j_sim_marksunder"] = true,
        ["j_sim_marklament"] = true,
        ["j_sim_markdread"] = true,
        ["j_sim_simoxbanana"] = true,
        ["j_sim_awakenedwillpower"] = true,
        ["j_sim_immortalsimoxbanana"] = true,
        ["j_sim_ultimateisshin"] = true,
        ["j_sim_masterlinerod"] = true,
        ["j_sim_tier0slime"] = true,
        ["j_sim_truestformofself"] = true
    },
})

SMODS.ObjectType({
    key = "sim_mycustom_jokers",
    cards = {
        ["j_sim_simsimsimsahur"] = true,
        ["j_sim_stupidasspowercard"] = true
    },
})


SMODS.current_mod.optional_features = function()
    return {
        cardareas = {} 
    }
end
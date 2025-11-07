--- STEAMODDED HEADER
--- MOD_NAME: Kingdom Hearts
--- MOD_ID: KEYBLADE
--- MOD_AUTHOR: [nebula434]
--- MOD_DESCRIPTION: Art is currently temporary I made a keyblade joker using the example mod template provided by elial1 on YT 
--- PREFIX: xmpl
----------------------------------------------
------------MOD CODE -------------------------


SMODS.Atlas{
    key = 'KeyBlade', --atlas key
    path = 'Jokers.png', --atlas' path in (yourMod)/assets/1x or (yourMod)/assets/2x
    px = 71, --width of one card
    py = 95 -- height of one card
}
SMODS.Joker{
    key = 'keyblade', --joker key
    loc_txt = { -- local text
        name = 'KeyBlade',
        text = {
                    'When {C:attention}Blind is defeated,', 'Gain {X:mult}+4{} at end of {C:attention}Round', '(Currently at {X:mult}+#1# {C:gray})' }
        --[[unlock = {
            'Be {C:legendary}cool{}',
        }]]
    },
    atlas = 'KeyBlade', --atlas' key
    rarity = 3, --rarity: 1 = Common, 2 = Uncommon, 3 = Rare, 4 = Legendary
    --soul_pos = { x = 0, y = 0 },
    cost = 6, --cost
    unlocked = true, --where it is unlocked or not: if true,
    discovered = true, --whether or not it starts discovered
    blueprint_compat = true, --can it be blueprinted/brainstormed/other
    eternal_compat = true, --can it be eternal
    perishable_compat = false, --can it be perishable
    pos = { x = 0, y = 0 }, --position in atlas, starts at 0, scales by the atlas' card size (px and py): {x = 1, y = 0} would mean the sprite is 71 pixels to the right
    config = {
        extra = { mult = 4,  mult_gain = 4 }
    },
    loc_vars = function(self, info_queue, center)
       --  info_queue[#info_queue + 1] = G.P_CENTERS.j_joker --adds "Joker"'s description next to this card's description
        return { vars = { center.ability.extra.mult } }
    end,
    check_for_unlock = function(self, args)
        if args.type == 'derek_loves_you' then
            --not a real type, just a joke
            unlock_card(self)
        end
        unlock_card(self) --unlocks the card if it isnt unlocked
    end,
    calculate = function(self, card, context)
        if context.main_eval and context.end_of_round then
            card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.mult_gain
            return {
                message = 'Key Unlocked!',
                colour = G.C.RED
            }

        end
            if context.joker_main then
                return {
                    card = card,
                    mult = card.ability.extra.mult,
                    message = '+' .. card.ability.extra.mult,
                    colour = G.C.MULT
                }
            end
        end,
        in_pool = function (self, wawa, wawa2)
        --whether or not this card is in the pool, return true if it is, return false if its not
        return true
        end,
        }
        ----------------------------------------------
        ------------MOD CODE END----------------------
        

local L = LANG.GetLanguageTableReference("en")

-- GENERAL ROLE LANGUAGE STRINGS
L[TANK.name] = "Tank"
L["info_popup_" .. TANK.name] = [[You are a Tank and work with the innocents. You start with lots of armor. Use it in a duel!]]
L["body_found_" .. TANK.abbr] = "They were a Tank!"
L["search_role_" .. TANK.abbr] = "This person was a Tank!"
L["target_" .. TANK.name] = "Tank"
L["ttt2_desc_" .. TANK.name] = [[The Tank is an innocent role with an armor buff!]]

-- OTHER ROLE LANGUAGE STRINGS
L["label_tank_head_damage_value"] = "Damage Scale (Head)"
L["label_tank_damage_value"] = "Damage Scale (Body)"


L["ttt2_tank_damage_scaled"] = "Damage was reduced to {reduced}" 
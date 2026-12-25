-- SPDX-License-Identifier: Apache-2.0
-- fsx_interiors: loads the buildings, rooms and pieces of the map that the
-- game leaves out in FiveM, and lets scripts change how they look.
fx_version 'cerulean'
game 'gta5'

version '0.1.0'
description 'FSX interiors'

shared_script 'config.lua'
shared_script 'shared/make.lua'
shared_script 'shared/places/map.lua'
shared_script 'shared/places/homes.lua'
shared_script 'shared/places/flats.lua'
shared_script 'shared/places/mansions.lua'
shared_script 'shared/places/offices.lua'
shared_script 'shared/places/businesses.lua'
shared_script 'shared/places/bases.lua'
shared_script 'shared/places/nightlife.lua'
shared_script 'shared/places/garages.lua'
shared_script 'shared/places/museum.lua'
shared_script 'shared/places/sights.lua'
shared_script 'shared/plan.lua'

client_script 'client/main.lua'
server_script 'server/main.lua'

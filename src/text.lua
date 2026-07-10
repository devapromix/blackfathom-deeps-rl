module('text', package.seeall)

require 'tcod'

local C = tcod.color

helpText = [[
--- Blackfathom Deeps ---

Long ago, the Moonshrine beneath the coast of Zoram was a sacred sanctuary
devoted to ancient lunar rituals. Over time, the shrine was swallowed by the
depths and corrupted by dark forces lurking below.

Now the flooded ruins are inhabited by naga, cultists, and twisted creatures 
born from the abyss.

Your task is to descend into the drowned temple, uncover the secrets hidden
within the ancient vaults, and destroy the monstrous hydra Aku'mai before
the corruption spreads to the surface. Good luck.


--- Keybindings ---

Move:  numpad,             Inventory:    i            Screenshot:   F11
       arrow keys,         Pick up:      g, ,         Talents:      t
       yuhjklbn            Drop:         d
Wait:  5, .                Quit:         q, Esc
Look:  x                   Help:         ?
]]


title = 'Blackfathom Deeps v.0.1'

intro = 'After days of searching along the coast of Zoram, you finally discover the entrance to the drowned shrine hidden beneath the cliffs...'

function getTitleScreen()
   return {
      {C.white, title},
      '',
      {C.lightGrey, 'by devapromix <devapromix@gmail.com>'},
      {C.lightGrey, 'based on Dwarftown by hmp <humpolec@gmail.com>'},
      '',
      '',
      '[Press any key to continue]',
   }
end

function getLoadingScreen()
   local sc = getTitleScreen()
   sc[7] = '[Creating the world, please wait...]'
   return sc
end

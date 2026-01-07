module Journal_2026_01_07 where

import Doc (Doc(..), section', p, p2, em)
import Base (Base (..))

doc :: (Doc repr, Base repr) => repr
doc = section' [title "How and What to Journal?",
  p "Recently I just read it might be a good idea to keep a journal. I have thought about it before, and tried several times. But I usually just stopped. I didn't know why. But what I read about it this time might help.",
  p2 $ text "Basically, this journal mentioned in the book " # em "The Joy of Compounding" # text " is a decision journal. It means that all the important decisions are jotted down, along with the reasons that reach those decisions. So that we can come back later and learn our lesson. I think this is a splendid idea. And I think I should start one also."
  ]

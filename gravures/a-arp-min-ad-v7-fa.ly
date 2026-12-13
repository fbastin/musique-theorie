\version "2.24.3"
%% Fichier produit par outils/generer_accords.py — ne pas modifier à la main.
#(set-global-staff-size 18)
\paper {
  indent = 0
  ragged-right = ##f
  %% Les trois doivent s'accorder : LilyPond rejette une largeur de ligne qui ne
  %% s'ajuste pas aux marges et revient silencieusement à ses valeurs par défaut
  %% (« margins do not fit with line-width »). D'où la largeur de page explicite.
  paper-width = 81\mm
  line-width = 79\mm
  top-margin = 1\mm
  bottom-margin = 1\mm
  left-margin = 1\mm
  right-margin = 1\mm
  oddHeaderMarkup = ##f
  evenHeaderMarkup = ##f
  oddFooterMarkup = ##f
  evenFooterMarkup = ##f
  bookTitleMarkup = ##f
  scoreTitleMarkup = ##f
}
\score {
  \new Staff {
    \accidentalStyle forget
    \clef bass
    \key ais \minor
    \omit Staff.TimeSignature
    \cadenzaOn
    eis,4_5 gisis,_4 bis,_3 dis_2 eis_1 gisis_4 bis_3 dis'_2 eis'_1 \bar "" \break dis'_2^\markup \vspace #1 bis_3 gisis_4 eis_1 dis_2 bis,_3 gisis,_4 eis,1_5
    \bar "|."
  }
  \layout { }
}

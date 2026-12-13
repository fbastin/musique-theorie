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
    \key dis \minor
    \omit Staff.TimeSignature
    \cadenzaOn
    ais,,4_3 cisis,_2 eis,_1 gis,_4 ais,_3 cisis_2 eis_1 gis_4 ais_3 \bar "" \break gis_4^\markup \vspace #1 eis_1 cisis_2 ais,_3 gis,_4 eis,_1 cisis,_2 ais,,1_3
    \bar "|."
  }
  \layout { }
}

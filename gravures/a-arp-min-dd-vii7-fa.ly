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
    cisis,4_5 eis,_4 gis,_3 b,_2 cisis_1 eis_4 gis_3 b_2 cisis'_1 \bar "" \break b_2^\markup \vspace #1 gis_3 eis_4 cisis_1 b,_2 gis,_3 eis,_4 cisis,1_5
    \bar "|."
  }
  \layout { }
}

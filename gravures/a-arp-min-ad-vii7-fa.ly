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
    gisis,4_5 bis,_4 dis_3 fis_2 gisis_1 bis_4 dis'_3 fis'_2 gisis'_1 \bar "" \break fis'_2^\markup \vspace #1 dis'_3 bis_4 gisis_1 fis_2 dis_3 bis,_4 gisis,1_5
    \bar "|."
  }
  \layout { }
}

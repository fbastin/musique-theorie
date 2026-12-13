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
    \key gis \minor
    \omit Staff.TimeSignature
    \cadenzaOn
    fisis,4_5 ais,_4 cis_3 e_2 fisis_1 ais_4 cis'_3 e'_2 fisis'_1 \bar "" \break e'_2^\markup \vspace #1 cis'_3 ais_4 fisis_1 e_2 cis_3 ais,_4 fisis,1_5
    \bar "|."
  }
  \layout { }
}

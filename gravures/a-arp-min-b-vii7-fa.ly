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
    \key b \minor
    \omit Staff.TimeSignature
    \cadenzaOn
    ais,,4_4 cis,_3 e,_2 g,_1 ais,_4 cis_3 e_2 g_1 ais_4 \bar "" \break g_1^\markup \vspace #1 e_2 cis_3 ais,_4 g,_1 e,_2 cis,_3 ais,,1_4
    \bar "|."
  }
  \layout { }
}

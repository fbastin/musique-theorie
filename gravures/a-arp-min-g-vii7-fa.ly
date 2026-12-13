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
    \key g \minor
    \omit Staff.TimeSignature
    \cadenzaOn
    fis,4_3 a,_2 c_1 ees_4 fis_3 a_2 c'_1 ees'_4 fis'_3 \bar "" \break ees'_4^\markup \vspace #1 c'_1 a_2 fis_3 ees_4 c_1 a,_2 fis,1_3
    \bar "|."
  }
  \layout { }
}

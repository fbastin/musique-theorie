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
    \clef treble
    \key e \minor
    \omit Staff.TimeSignature
    \cadenzaOn
    dis'4^3 fis'^4 a'^1 c''^2 dis''^3 fis''^4 a''^1 c'''^2 dis'''^3 \bar "" \break c'''^2^\markup \vspace #1 a''^1 fis''^4 dis''^3 c''^2 a'^1 fis'^4 dis'1^3
    \bar "|."
  }
  \layout { }
}
